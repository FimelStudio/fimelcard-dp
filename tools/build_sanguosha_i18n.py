"""Localize only Sanguosha; preserve gameplay IDs and other games' output."""
import json,re
from pathlib import Path
import i18n
from sanguosha_codegen import PACK,ROOT,RP,js,put
from sanguosha_localization import translate
from compact_game_functions import expand,MARKER


def build(apply=True):
    outputs={};used=set()
    for path in sorted((ROOT/'function').rglob('*.mcfunction')):
        name=path.relative_to(ROOT/'function').as_posix()[:-11]
        if name.startswith(('_compact/','i18n/')):continue
        raw=path.read_text(encoding='utf8')
        source=expand(path,raw) if raw.startswith(MARKER+'\n') else raw
        after=i18n.localize_output(path,source)
        # Sanguosha's display-only legacy labels use the same coercion protocol,
        # with a compatibility map for pre-localization saved matches.
        after=after.replace('function cardtable:i18n/call ', 'function sanguosha:i18n/call ')
        used.update(re.findall(r'fimel_card\.[a-z0-9_.]+',after));outputs[path]=after
    missing={}
    records=[]
    for record in i18n.catalog():
        if record['namespace']!='sanguosha':records.append(record);continue
        if record['key'] not in used:continue
        if record.get('kind')!='layout':
            english=translate(record['zh_cn'])
            if english is None:missing[record['zh_cn']]=record['context']
            else:record['en_us']=english
        records.append(record)
    if missing:
        report=PACK/'tools/i18n/sanguosha_missing.json'
        report.write_text(json.dumps(missing,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
        raise ValueError(f'{len(missing)} Sanguosha phrases need English review: {report}')
    # All SGS keys are new in this release. Discard only unused SGS extraction
    # drafts, keeping every already-published key belonging to another game.
    i18n.flush()
    i18n.SOURCE.write_text(json.dumps(sorted(records,key=i18n.sort_key),ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    if not apply:return
    for path,after in outputs.items():path.write_text(after,encoding='utf8')
    legacy={}
    for record in records:
        text=record['zh_cn']
        if record['namespace']=='sanguosha' and record.get('kind')!='layout' and i18n.CJK.search(text) and '$(' not in text:
            legacy.setdefault(text,record['key'])
    put('i18n/coerce',[
        'execute if data storage cardtable:i18n value.translate run return run function cardtable:i18n/coerce',
        'execute if data storage cardtable:i18n value.text run return run function cardtable:i18n/coerce',
        'execute if data storage cardtable:i18n value[0] run return run function cardtable:i18n/coerce',
        'function sanguosha:i18n/legacy_scalar',
        'function cardtable:i18n/coerce',
    ])
    put('i18n/legacy_scalar',[
        'execute if data storage cardtable:i18n '+js({'value':text})+' run return run data modify storage cardtable:i18n value set value '+js(key)
        for text,key in legacy.items()
    ])
    common=PACK/'data/cardtable/function/i18n'
    for name in ('call','coerce_field'):
        text=(common/(name+'.mcfunction')).read_text(encoding='utf8')
        if name=='call':
            extra=[]
            for field in ('description','public_label'):
                extra.append('$execute if predicate {condition:"minecraft:value_check",value:$('+field+'),range:1} '
                    'if data $(source) $(target) $(prefix)'+field+' '
                    'unless data $(source) $(target) $(prefix)'+field+'.translate '
                    'unless data $(source) $(target) $(prefix)'+field+'.text '
                    'run function sanguosha:i18n/coerce_field {source:"$(source)",target:"$(target)",path:"$(prefix)'+field+'"}')
            text='\n'.join(extra)+'\n'+text
        text=text.replace('function cardtable:i18n/coerce_field ','function sanguosha:i18n/coerce_field ')
        text=text.replace('function cardtable:i18n/coerce\n','function sanguosha:i18n/coerce\n')
        put('i18n/'+name,text)
    for locale in ('zh_cn','en_us','ja_jp'):
        path=RP/f'assets/card/lang/{locale}.json'
        data=json.loads(path.read_text(encoding='utf8')) if path.exists() else {}
        for key in list(data):
            if key.startswith('fimel_card.game.24.sanguosha.'):del data[key]
        for record in records:
            if record['namespace']=='sanguosha':data[record['key']]=i18n.language_template(record,locale)
        data=dict(sorted(data.items(),key=lambda item:(int(m[1]) if (m:=re.match(r'fimel_card\.game\.(\d+)\.',item[0])) else 0,item[0])))
        path.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    review=PACK/'tools/i18n/rules_english.json'
    rules=json.loads(review.read_text(encoding='utf8'))
    rules['sanguosha']={r['key'].rsplit('.',1)[-1]:r['en_us'] for r in records if r['namespace']=='sanguosha' and r['context']=='rules/show'}
    review.write_text(json.dumps(rules,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    stale=PACK/'tools/i18n/sanguosha_missing.json'
    stale.unlink(missing_ok=True)
    print('Sanguosha bilingual runtime:',sum(r['namespace']=='sanguosha' for r in records),'keys;',len(outputs),'functions.')


if __name__=='__main__':build()
