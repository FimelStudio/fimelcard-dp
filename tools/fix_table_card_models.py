"""Shared poker geometry for Avalon reveal cards and all Skull contexts."""
from pathlib import Path
import json
import shutil

PACK = Path(__file__).resolve().parents[1]
RESOURCES = PACK.parents[3]/'resourcepacks'
ROLES = ('merlin','percival','loyalist','morgana','assassin','oberon','minion')


def write(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2)+'\n', encoding='utf8')


def geometry(root, centered=False):
    model = json.loads((root/'models/item/fake_card.json').read_text(encoding='utf8'))
    for element in model['elements']:
        if centered:
            # Poker's bounds are centered at (7,9,8.5), rather than (8,8,8).
            for field in ('from','to'):
                element[field] = [v+d for v,d in zip(element[field], (1,-1,-0.5))]
            if 'rotation' in element:
                element['rotation']['origin'] = [v+d for v,d in zip(element['rotation']['origin'], (1,-1,-0.5))]
        for face in element['faces'].values():
            face.update(texture='#edge', uv=[0,0,16,16])
    model['elements'][0]['faces']['north'] = {'texture':'#front','uv':[0,0,16,16]}
    model['elements'][0]['faces']['south'] = {'texture':'#back','uv':[16,0,0,16]}
    return model


def roots():
    return [RESOURCES/name/'assets/card' for name in ('fimelcard-rp','Fimel桌游馆')]


def build_avalon_models():
    for root in roots():
        for role in ROLES:
            path = root/f'models/item/avalon/reveal/{role}.json'
            original = json.loads(path.read_text(encoding='utf8'))
            model = geometry(root, centered=True)
            model['textures'] = {'front':f'card:avalon/{role}', 'back':'card:avalon/reveal_back',
                                 'edge':'card:avalon/hand_edge','particle':f'card:avalon/{role}'}
            # Preserve the authored artwork crop, including on repeated runs.
            model['elements'][0]['faces']['north']['uv'] = original['elements'][0]['faces']['north']['uv']
            write(path, model)
    path = PACK/'data/avalon/function/reveal/init.mcfunction'
    text = path.read_text(encoding='utf8')
    text = text.replace('right_rotation:[0f,1f,0f,0f]', 'right_rotation:[0f,0f,0f,1f]')
    text = text.replace('scale:[0.78f,0.78f,0.78f]', 'scale:[0.43f,0.43f,0.43f]')
    path.write_text(text, encoding='utf8')


def build_skull_models():
    source = RESOURCES/'fimelcard-rp/assets/card/textures/item/skull/hand_edge.png'
    for root in roots():
        edge = root/'textures/item/skull/hand_edge.png'
        edge.parent.mkdir(parents=True, exist_ok=True)
        if edge.resolve() != source.resolve(): shutil.copyfile(source, edge)
        for table in (False,True):
            model = geometry(root, centered=table)
            model['textures'] = {'front':'card:item/skull/back','back':'card:item/skull/back',
                                 'edge':'card:item/skull/hand_edge','particle':'card:item/skull/hand_edge'}
            write(root/f'models/item/skull/{"table" if table else "hand"}_base.json', model)
        for group in ('', *(f'set{seat}/' for seat in range(1,9))):
            for kind in ('flower','skull','back'):
                texture = f'card:item/skull/{group}{kind}'
                textures = {'front':texture, 'back':f'card:item/skull/{group}back',
                            'edge':'card:item/skull/hand_edge', 'particle':texture}
                for table in (False,True):
                    model = {'parent':f'card:item/skull/{"table" if table else "hand"}_base',
                             'textures':textures}
                    write(root/f'models/item/skull/{group}{kind}{"_table" if table else ""}.json', model)
                item = {'model':{'type':'minecraft:select','property':'minecraft:display_context',
                        'cases':[{'when':['thirdperson_righthand','thirdperson_lefthand'],
                                  'model':{'type':'minecraft:model','model':f'card:item/skull/{group}back'}},
                                 {'when':['none','on_shelf'],'model':{'type':'minecraft:model','model':texture+'_table'}}],
                        'fallback':{'type':'minecraft:model','model':texture}}}
                write(root/f'items/skull/{group}{kind}.json', item)
    from build_skull_simple_art import build as build_simple_art
    build_simple_art()


if __name__ == '__main__':
    build_avalon_models()
    build_skull_models()
