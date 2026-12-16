"""Audit actual runtime translation components against both language dictionaries."""
import json
import re
from collections import Counter
from pathlib import Path
import i18n
from compact_game_functions import expand,MARKER


def arguments_required(text):
    implicit=0;required=0
    for match in re.finditer(r'%%|%(?:(\d+)\$)?s',text):
        if match[0]=='%%':continue
        if match[1]:index=int(match[1])
        else:implicit+=1;index=implicit
        required=max(required,index)
    return required


def nodes(source):
    objects,strings=i18n.spans(source)
    own={id(obj):[] for obj in objects}
    for item in strings:
        if item[1] is not None:own[id(item[1])].append(item)
    for obj in objects:
        if not obj.end:continue
        values={key:i18n.unquote(match[0]) for match,_,key,_ in own[id(obj)] if key in ('translate','text')}
        key=values.get('translate')
        if key and key.startswith('fimel_card.'):
            count=0
            for member in i18n._members(source[obj.start:obj.end]):
                field=re.match(r'''\s*["']?with["']?\s*:\s*(.*)''',member,re.S)
                if field:
                    array=field[1].strip()
                    count=(len(i18n._members(array)) if array[1:-1].strip() else 0) if array.startswith('[') else None
            yield key,count,'translate'
        elif values.get('text','').startswith('fimel_card.') and obj.keys<=i18n.STYLE and not obj.function_args:
            yield values['text'],0,'literal'
    for match,_,_,_ in strings:
        value=i18n.unquote(match[0])
        if 'fimel_card.' in value and ('{text:' in value or '"text"' in value or '"translate"' in value or '{translate:' in value):
            yield from nodes(value)


def audit():
    languages={locale:json.loads((i18n.RP/f'assets/card/lang/{locale}.json').read_text(encoding='utf8')) for locale in ('zh_cn','en_us','ja_jp')}
    issues=[];checked=0
    paths=sorted(path for path in (i18n.PACK/'data').rglob('*') if path.suffix in ('.mcfunction','.json'))
    for path in paths:
        raw=path.read_text(encoding='utf-8-sig')
        if path.parent.name=='_compact' and raw.startswith(MARKER):continue
        source=expand(path,raw) if raw.startswith(MARKER) else raw
        chunks=[(1,source)] if path.suffix=='.json' else enumerate(source.splitlines(),1)
        for number,line in chunks:
            if line.lstrip().startswith('#') or 'fimel_card.' not in line:continue
            for key,count,kind in nodes(line):
                checked+=1
                missing=[locale for locale,data in languages.items() if key not in data]
                required=max((arguments_required(data.get(key,'')) for data in languages.values()),default=0)
                if missing or kind=='literal' or (count is not None and count<required):
                    issues.append({'path':path.relative_to(i18n.PACK).as_posix(),'line':number,'key':key,
                                   'required':required,'provided':count,'kind':kind,'missing_locales':missing})
    return {'checked':checked,'issues':issues,'by_namespace':dict(Counter(item['path'].split('/')[1] for item in issues))}


if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path)
    args=parser.parse_args();report=audit()
    if args.output:args.output.write_bytes((json.dumps(report,ensure_ascii=False,indent=2)+'\n').encode('utf8'))
    print(json.dumps({key:value for key,value in report.items() if key!='issues'},ensure_ascii=False,indent=2))
    if not args.output:print(json.dumps(report['issues'],ensure_ascii=False,indent=2))
    raise SystemExit(bool(report['issues']))
