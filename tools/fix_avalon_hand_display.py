"""Use the shared poker card geometry in first person; keep private contexts."""
from pathlib import Path
import json
import shutil

PACK = Path(__file__).resolve().parents[1]
VERSION = PACK.parents[3]
ROLES = ('merlin', 'percival', 'loyalist', 'morgana', 'assassin', 'oberon', 'minion')


def build():
    for name in ('fimelcard-rp', 'Fimel桌游馆'):
        root = VERSION / 'resourcepacks' / name / 'assets/card'
        edge = root / 'textures/avalon/hand_edge.png'
        shutil.copyfile(VERSION / 'resourcepacks/fimelcard-rp/assets/card/textures/item/skull/hand_edge.png', edge)
        atlas_path = root.parent/'minecraft/atlases/items.json'
        atlas = json.loads(atlas_path.read_text(encoding='utf8'))
        source = {'type':'minecraft:single', 'resource':'card:avalon/hand_edge'}
        if not any(s.get('resource') == source['resource'] for s in atlas['sources']):
            atlas['sources'].append(source)
            atlas_path.write_text(json.dumps(atlas, ensure_ascii=False, indent=2)+'\n', encoding='utf8')
        base = json.loads((root / 'models/item/fake_card.json').read_text(encoding='utf8'))
        base['textures'] = {'front': 'card:avalon/merlin', 'back': 'card:avalon/reveal_back',
                            'edge': 'card:avalon/hand_edge', 'particle': 'card:avalon/merlin'}
        for element in base['elements']:
            for face in element['faces'].values():
                face.update(texture='#edge', uv=[0, 0, 16, 16])
        base['elements'][0]['faces']['north'] = {'texture': '#front', 'uv': [0, 0, 16, 16]}
        base['elements'][0]['faces']['south'] = {'texture': '#back', 'uv': [16, 0, 0, 16]}
        def write(path, value):
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(json.dumps(value, ensure_ascii=False, indent=2)+'\n', encoding='utf8')
        write(root / 'models/item/avalon/hand/base.json', base)
        for role in ROLES:
            write(root / f'models/item/avalon/hand/{role}.json', {
                'parent': 'card:item/avalon/hand/base',
                'textures': {'front': f'card:avalon/{role}', 'particle': f'card:avalon/{role}'}})
            path = root / f'items/avalon/{role}.json'
            item = json.loads(path.read_text(encoding='utf8'))
            for case in item['model']['cases']:
                if case['when'] in ('firstperson_righthand', 'firstperson_lefthand'):
                    case['model']['model'] = f'card:item/avalon/hand/{role}'
            write(path, item)
    from fix_table_card_models import build_avalon_models
    build_avalon_models()


if __name__ == '__main__':
    build()
