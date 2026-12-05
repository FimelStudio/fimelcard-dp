"""Audit runtime PNG duplicates and conservative JSON texture references."""
from pathlib import Path
from collections import defaultdict
import argparse,hashlib,json,re,zipfile
from PIL import Image
from boardgame_assets import RP,PACK


def audit():
    refs=defaultdict(list);errors=[];groups=defaultdict(lambda:{'bytes':0,'files':0});images=[];pixels=defaultdict(list)
    def ref(identifier,owner):
        if not isinstance(identifier,str) or identifier.startswith('#') or '$(' in identifier:return
        ns,name=identifier.split(':',1) if ':' in identifier else ('minecraft',identifier)
        if not re.fullmatch(r'[a-z0-9_./-]+',name):return
        rel=f'assets/{ns}/textures/'+name.removesuffix('.png')+'.png'
        refs[rel].append(owner)
    def walk(value,owner):
        if isinstance(value,dict):
            for name,child in value.items():
                if name=='textures' and isinstance(child,dict):
                    for identifier in child.values():ref(identifier,owner)
                elif name in ('file','texture') and isinstance(child,str) and (child.endswith('.png') or ':' in child):ref(child,owner)
                elif name=='resource' and isinstance(child,str) and child.endswith('.png'):ref(child,owner)
                walk(child,owner)
        elif isinstance(value,list):
            for child in value:walk(child,owner)
    for path in (RP/'assets').rglob('*.json'):
        try:walk(json.loads(path.read_text(encoding='utf-8-sig')),path.relative_to(RP).as_posix())
        except (UnicodeError,json.JSONDecodeError) as error:errors.append(f'{path}: {error}')
    version=PACK.parents[3];client=version/(version.name+'.jar')
    with zipfile.ZipFile(client) as jar:vanilla=set(jar.namelist())
    for rel,owners in refs.items():
        if not (RP/rel).is_file() and rel not in vanilla:errors.append({'missing':rel,'owners':owners})
    for path in sorted((RP/'assets').rglob('*.png')):
        rel=path.relative_to(RP).as_posix();size=path.stat().st_size
        with Image.open(path) as image:
            image.load();rgba=image.convert('RGBA');dimensions=list(rgba.size)
            digest=hashlib.sha256(rgba.tobytes()).hexdigest()
        parts=Path(rel).parts;kind=parts[3] if len(parts)>3 else 'other';game=parts[4] if len(parts)>4 else 'other'
        group=kind+'/'+game
        groups[group]['bytes']+=size;groups[group]['files']+=1
        record={'path':rel,'bytes':size,'size':dimensions,'rgba_sha256':digest,'references':len(refs.get(rel,[]))}
        images.append(record);pixels[(tuple(dimensions),digest)].append(record)
    duplicates=[{'bytes':sum(v['bytes'] for v in values)-max(v['bytes'] for v in values),'files':values} for values in pixels.values() if len(values)>1]
    duplicates.sort(key=lambda v:-v['bytes'])
    return {'runtime_png_bytes':sum(i['bytes'] for i in images),'pngs':len(images),'groups':dict(sorted(groups.items())),
            'duplicates':duplicates,'unreferenced_candidates':[i for i in images if not i['references']],
            'images':images,'missing_references':errors}


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--output',type=Path,required=True);args=parser.parse_args()
    report=audit();args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf8')
    print(json.dumps({k:v for k,v in report.items() if k in ('runtime_png_bytes','pngs','groups','missing_references')},ensure_ascii=False))
    print('Largest duplicate groups:',json.dumps(report['duplicates'][:8],ensure_ascii=False))
    print('Unreferenced candidates:',json.dumps(sorted(report['unreferenced_candidates'],key=lambda v:-v['bytes'])[:15],ensure_ascii=False))
