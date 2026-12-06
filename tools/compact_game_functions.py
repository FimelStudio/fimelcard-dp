"""Share literal generated functions without changing their callable IDs.

Run after generators/pause guards. Each helper has at most eight literal
argument sets, matching 26.2 MacroFunction's eight-entry cache. Existing
macros, input guards and rule/settings windows are left alone. Every expanded
command is checked against its pre-compaction SHA-256, including return order.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import zlib
from collections import defaultdict
from pathlib import Path

PACK=Path(__file__).resolve().parents[1]
NAMESPACES=('xiangqi','sanguosha','gomoku','chess','catan','weiqi')
MANIFEST=PACK/'tools/function_compaction_manifest.json'
MARKER='# fimel:shared-v1'
TOKEN=re.compile(r'''"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|-?\d+(?:\.\d+)?[bBsSlLfFdD]?''')
CALL=re.compile(r'return run function ([a-z_]+):(_compact/[a-f0-9]+)(?: (\{.*\}))?')
VARIABLE=re.compile(r'\$\(([a-z0-9_]+)\)')
CACHE_SIZE=8


def digest(text):
    return hashlib.sha256(text.encode('utf8')).hexdigest()


def literal(token):
    # IntTag stringification is exact here; all quoted/typed/padded literals
    # stay strings so 001, 1b, JSON escaping and resource IDs survive intact.
    if re.fullmatch(r'-?(?:0|[1-9]\d*)',token):
        value=int(token)
        if -(2**31)<=value<2**31 and str(value)==token:return value
    return token


def parameter_name(index):
    result=''
    while True:
        result=chr(97+index%26)+result
        index=index//26-1
        if index<0:return result


def commands(text):
    return '\n'.join(line for line in text.splitlines()
                     if line.strip() and not line.lstrip().startswith('#'))+'\n'


def expand(path,raw=None):
    """Recover executable source; never execute commands or mutate storage."""
    raw=path.read_text(encoding='utf8') if raw is None else raw
    if not raw.startswith(MARKER+'\n'):return commands(raw)
    match=CALL.fullmatch(commands(raw).strip())
    if not match:raise ValueError('Malformed owned wrapper: '+str(path))
    namespace,helper,argument=match.groups()
    root=PACK/'data'/namespace/'function'
    target=root/(helper+'.mcfunction')
    if path.resolve().is_relative_to(root.resolve()) is False:
        raise ValueError('Wrapper crossed namespace: '+str(path))
    source=target.read_text(encoding='utf8')
    if not source.startswith(MARKER+'\n'):raise ValueError('Unowned helper: '+str(target))
    args=json.loads(argument) if argument else {}
    result=[]
    for line in source.splitlines():
        if not line or line.lstrip().startswith('#'):continue
        if line.startswith('$'):
            line=VARIABLE.sub(lambda m:str(args[m[1]]),line[1:])
        result.append(line)
    return '\n'.join(result)+'\n'


def archive_size(path,data):
    # Raw deflate plus local/central headers; require ZIP savings too.
    encoded=data if isinstance(data,bytes) else data.encode('utf8')
    return len(zlib.compress(encoded,9))-6+76+2*len(path.encode('utf8'))


def read_manifest():
    return json.loads(MANIFEST.read_text(encoding='utf8')) if MANIFEST.exists() else {'version':1,'games':{}}


def plan(namespace,previous):
    root=PACK/'data'/namespace/'function'
    records={};groups=defaultdict(list)
    before=0;actual_before=0
    for path in sorted(root.rglob('*.mcfunction')):
        if '_compact' in path.relative_to(root).parts:continue
        name=path.relative_to(root).with_suffix('').as_posix()
        raw=path.read_text(encoding='utf8');raw_bytes=path.read_bytes();body=expand(path,raw)
        old=previous.get('functions',{}).get(name)
        size=old[1] if raw.startswith(MARKER) and old and digest(body)==old[0] else len(raw_bytes)
        before+=size;actual_before+=path.stat().st_size
        zip_size=old[3] if raw.startswith(MARKER) and old and digest(body)==old[0] else archive_size(name+'.mcfunction',raw_bytes)
        records[name]={'path':path,'raw':raw,'raw_bytes':raw_bytes,'body':body,'bytes':size,'zip':zip_size}
        if ('$'+'(' in body or '# table-pause: begin' in raw
            or path.parent.name in ('settings','rules') or len(body.encode('utf8'))<256):continue
        pieces=TOKEN.split(body);values=TOKEN.findall(body)
        if values:groups[(path.parent.as_posix(),tuple(pieces))].append((name,values))
    outputs={};helpers={};proof={};zip_saved=0
    for (_,pieces),group in sorted(groups.items()):
        for offset in range(0,len(group),CACHE_SIZE):
            chunk=group[offset:offset+CACHE_SIZE]
            if len(chunk)<2:continue
            parameters={};replacements=[]
            for column in zip(*(values for _,values in chunk)):
                if len(set(column))==1:replacements.append(column[0])
                else:
                    key=parameters.setdefault(column,parameter_name(len(parameters)))
                    replacements.append('$('+key+')')
            template=''.join(part+(replacements[i] if i<len(replacements) else '')
                             for i,part in enumerate(pieces))
            template=MARKER+'\n'+'\n'.join(('$' if '$(' in line else '')+line
                                             for line in template.splitlines())+'\n'
            # Include membership so two identical templates cannot accidentally
            # merge into a helper with more than eight cached variants.
            helper='_compact/'+digest(template+'\0'+'\0'.join(name for name,_ in chunk))[:16]
            wrappers={}
            for index,(name,_) in enumerate(chunk):
                args={key:literal(column[index]) for column,key in parameters.items()}
                value=MARKER+'\nreturn run function '+namespace+':'+helper
                if args:value+=' '+json.dumps(args,ensure_ascii=False,separators=(',',':'))
                wrappers[name]=value+'\n'
            new=sum(len(s.encode('utf8')) for s in wrappers.values())+len(template.encode('utf8'))
            old=sum(records[name]['bytes'] for name in wrappers)
            old_zip=sum(records[name]['zip'] for name in wrappers)
            new_zip=sum(archive_size(name+'.mcfunction',text) for name,text in wrappers.items())+archive_size(helper+'.mcfunction',template)
            if old-new<512 or new>old*.8 or old_zip-new_zip<128:continue
            if max(len(line.encode('utf8')) for text in [template,*wrappers.values()] for line in text.splitlines())>32000:continue
            outputs.update(wrappers);helpers[helper]=template;zip_saved+=old_zip-new_zip
            for name in wrappers:
                body=records[name]['body']
                proof[name]=[digest(body),records[name]['bytes'],len(body.splitlines()),records[name]['zip']]
    # A partial rebuild can change grouping. Restore unmatched old wrappers
    # before retiring helpers so no dangling function IDs can be left behind.
    for name,record in records.items():
        if record['raw'].startswith(MARKER) and name not in outputs:outputs[name]=record['body']
    after=sum(len(outputs[name].encode('utf8')) if name in outputs else len(record['raw_bytes']) for name,record in records.items())
    after+=sum(len(text.encode('utf8')) for text in helpers.values())
    return records,outputs,helpers,{'before_bytes':before,'after_bytes':after,'zip_saved_estimate':zip_saved,
                                  'functions':proof,'helpers':list(helpers)}


def verify(namespaces=None):
    manifest=read_manifest();count=0
    for namespace in namespaces or NAMESPACES:
        info=manifest['games'].get(namespace,{})
        variants=defaultdict(set)
        for name,(expected,*_) in info.get('functions',{}).items():
            path=PACK/f'data/{namespace}/function/{name}.mcfunction'
            raw=path.read_text(encoding='utf8')
            if not raw.startswith(MARKER):raise AssertionError('Regenerated source needs compaction: '+str(path))
            match=CALL.fullmatch(commands(raw).strip());assert match,path
            variants[match[2]].add(match[3] or '{}')
            if digest(expand(path,raw))!=expected:raise AssertionError('Changed expansion: '+str(path))
            count+=1
        assert all(len(values)<=CACHE_SIZE for values in variants.values()),namespace
    return count


def build(namespaces=None,apply=False):
    namespaces=[name for name in namespaces or NAMESPACES if name in NAMESPACES]
    manifest=read_manifest();summaries={}
    for namespace in namespaces:
        previous=manifest['games'].get(namespace,{})
        records,outputs,helpers,info=plan(namespace,previous)
        if apply:
            # Validate every input before writing any replacements.
            for record in records.values():
                if record['path'].read_bytes()!=record['raw_bytes']:
                    raise RuntimeError('Source changed during compaction: '+str(record['path']))
            root=PACK/'data'/namespace/'function'
            for name,text in helpers.items():
                path=root/(name+'.mcfunction');path.parent.mkdir(exist_ok=True)
                path.write_bytes(text.encode('utf8'))
            for name,text in outputs.items():records[name]['path'].write_bytes(text.encode('utf8'))
            keep=set(helpers)
            for name in previous.get('helpers',[]):
                if name in keep:continue
                path=root/(name+'.mcfunction')
                if path.resolve().parent!=(root/'_compact').resolve():raise ValueError(name)
                if path.exists() and path.read_text(encoding='utf8').startswith(MARKER):path.unlink()
            manifest['games'][namespace]=info
        summaries[namespace]={key:value for key,value in info.items() if key not in ('functions','helpers')}
        summaries[namespace].update(functions=len(info['functions']),helpers=len(helpers))
    if apply:
        MANIFEST.write_text(json.dumps(manifest,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf8')
        verify(namespaces)
    return summaries


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--namespace',action='append',choices=NAMESPACES)
    parser.add_argument('--apply',action='store_true')
    parser.add_argument('--verify',action='store_true')
    args=parser.parse_args()
    if args.verify:print('Verified unchanged command expansions:',verify(args.namespace))
    else:print(json.dumps(build(args.namespace,args.apply),indent=2))
