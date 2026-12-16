"""Check full flip swept bounds, resource routing and matching pack textures."""
import itertools, json, math, re, hashlib
from pathlib import Path
from PIL import Image
from fix_table_card_models import roots

PACK=Path(__file__).resolve().parents[1]


def check():
    model=json.loads((roots()[0]/'models/item/skull/table_base.json').read_text())
    dimensions=[max(e['to'][i] for e in model['elements'])-min(e['from'][i] for e in model['elements']) for i in range(3)]
    # Include the rounded/beveled perimeter, not just the central artwork face.
    scale=.68*model['display']['on_shelf']['scale'][0]/16
    swept=math.hypot(dimensions[0],dimensions[2])*scale/2
    length=dimensions[1]*scale/2
    tables={4:[],8:[]}
    source=(PACK/'data/skull/function/visual/refresh.mcfunction').read_text(encoding='utf8')
    for line in source.splitlines():
        if 'function skull:visual/card ' not in line:continue
        capacity=int(re.search(r'ct_capacity matches (\d+)',line)[1])
        cell=json.loads(line.split('function skull:visual/card ',1)[1])
        hx,hz=(swept,length) if cell['yaw'] in (0,180) else (length,swept)
        tables[capacity].append((cell['x'],cell['z'],hx,hz))
    pairs=0;clearance=10
    for capacity,cards in tables.items():
        assert len(cards)==capacity*4
        for a,b in itertools.combinations(cards,2):
            gap=max(abs(a[0]-b[0])-a[2]-b[2],abs(a[1]-b[1])-a[3]-b[3])
            assert gap>0,(capacity,a,b,gap)
            clearance=min(clearance,gap);pairs+=1
    assert 1.055+.14-swept>1.03
    for seat in range(1,9):
        for kind in ('flower','skull','back'):
            hashes=[]
            for root in roots():
                path=root/f'textures/item/skull/set{seat}/{kind}.png'
                assert Image.open(path).size==(256,384)
                hashes.append(hashlib.sha256(path.read_bytes()).hexdigest())
                assert Image.open(path.with_name(kind+'_gui.png')).size==(64,64)
                item=json.loads((root/f'items/skull/set{seat}/{kind}.json').read_text(encoding='utf8'))['model']
                gui=next(c['model']['model'] for c in item['cases'] if c['when']=='gui')
                assert gui==f'card:item/skull/set{seat}/{kind}_gui'
                assert (root/f'models/item/skull/set{seat}/{kind}_gui.json').is_file()
            assert len(set(hashes))==1
    return {'card_pairs':pairs,'minimum_swept_clearance':round(clearance,5),
            'sets':8,'faces':16,'backs':8,'gui_routes':48,'packs':2}


if __name__=='__main__':print(json.dumps(check()))
