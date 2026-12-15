"""检查三国杀模型继承、纹理、物品定义、字体条带和声音引用。"""
from functools import lru_cache
from pathlib import Path
import json
import hashlib
import re
from PIL import Image
from sanguosha_codegen import RP,PACK,DIALOG_TEXT_PADDING,INSPECT_CONTENT_WIDTH
from sanguosha_catalog import HEROES,deck
from compact_game_functions import expand


ASSETS=RP/'assets'


def resource(identifier,kind,suffix):
    namespace,name=identifier.split(':',1) if ':' in identifier else ('minecraft',identifier)
    return ASSETS/namespace/kind/(name if name.endswith(suffix) else name+suffix)


def read(path):
    assert path.is_file(),f'Missing resource: {path}'
    return json.loads(path.read_text(encoding='utf8'))


@lru_cache(None)
def model(identifier,ancestors=()):
    assert identifier not in ancestors,f'Model inheritance cycle: {identifier}'
    value=read(resource(identifier,'models','.json'))
    parent=model(value['parent'],ancestors+(identifier,)) if value.get('parent') else {}
    merged=dict(parent,**value)
    merged['textures']=dict(parent.get('textures',{}),**value.get('textures',{}))
    return merged


def texture(identifier,textures,seen=()):
    if identifier.startswith('#'):
        key=identifier[1:]
        assert key not in seen,f'Texture reference cycle: {identifier}'
        assert key in textures,f'Unknown texture variable: {identifier}'
        return texture(textures[key],textures,seen+(key,))
    path=resource(identifier,'textures','.png')
    assert path.is_file(),f'Missing texture: {path}'


def nodes(value):
    if isinstance(value,dict):
        yield value
        for child in value.values():yield from nodes(child)
    elif isinstance(value,list):
        for child in value:yield from nodes(child)


@lru_cache(None)
def font_advances(identifier):
    """Vanilla bitmap and fixed-width Unifont advances, before line centering."""
    widths={}
    for provider in read(resource(identifier,'font','.json'))['providers']:
        if provider['type']=='space':
            for char,width in provider['advances'].items():widths.setdefault(char,width)
        elif provider['type']=='bitmap':
            with Image.open(resource(provider['file'],'textures','.png')).convert('RGBA') as image:
                rows=provider['chars'];w=image.width//len(rows[0]);h=image.height//len(rows)
                for y,row in enumerate(rows):
                    for x,char in enumerate(row):
                        if char=='\0':continue
                        box=image.crop((x*w,y*h,(x+1)*w,(y+1)*h)).getchannel('A').getbbox()
                        widths.setdefault(char,int((box[2] if box else 0)*provider['height']/h+.5)+1)
        elif provider['type']=='unihex':
            assert provider['hex_file']=='minecraft:font/unifont.zip'
            assert provider['size_overrides']==[{'from':'\0','to':'\uffff','left':0,'right':15}]
            widths['__unifont_bmp']=9
    return widths


def inspection_layout():
    panels=rows_checked=0
    for path in (PACK/'data/sanguosha/function/inspect/images').rglob('*.mcfunction'):
        command=next(line for line in expand(path,path.read_text(encoding='utf8')).splitlines() if 'dialog.body append value ' in line)
        body=json.loads(command.split('dialog.body append value ',1)[1])
        def components(component,font='minecraft:default'):
            component={**component,'font':component.get('font',font),'text':language.get(component.get('translate'),component.get('fallback',component.get('text','')))}
            yield component
            for child in component.get('extra',[]):yield from components(child,component['font'])
        for locale in ('zh_cn','en_us','ja_jp'):
            language=read(ASSETS/f'card/lang/{locale}.json')
            row_widths=[0]
            for component in components(body['contents']):
                for char in component['text']:
                    if char=='\n':row_widths.append(0);continue
                    assert not component.get('bold',False),path
                    widths=font_advances(component.get('font','minecraft:default'))
                    width=widths.get(char)
                    if width is None and ord(char)<=0xffff:width=widths.get('__unifont_bmp')
                    assert width is not None,f'Unknown inspection glyph: {path} {char!r}'
                    row_widths[-1]+=width
            # The client's PlainMessageHandler centers each line separately. Equal
            # advances keep every image strip at the same x, even on empty rows.
            assert set(row_widths)=={INSPECT_CONTENT_WIDTH},f'Inspection strips drift when lines are centered: {path}: {row_widths}'
            assert max(row_widths)<=body['width']-2*DIALOG_TEXT_PADDING,f'Client widget padding wraps image strips: {path}'
            assert len(row_widths)>=16,path
        panels+=1;rows_checked+=len(row_widths)
    assert panels>=len(deck())+len(HEROES)
    return panels,rows_checked


def main():
    root=ASSETS/'card'
    models=list((root/'models/item/sanguosha').rglob('*.json'))
    items=list((root/'items/sanguosha').rglob('*.json'))
    for path in models:
        identifier='card:'+path.relative_to(root/'models').with_suffix('').as_posix()
        value=model(identifier)
        for identifier in value['textures'].values():texture(identifier,value['textures'])
        for node in nodes(value.get('elements',[])):
            if 'texture' in node:texture(node['texture'],value['textures'])
    for path in items:
        for node in nodes(read(path)):
            if node.get('type')=='minecraft:model':model(node['model'])
    cards=deck()
    sources=RP/'.source/sanguosha'
    identity_sources=read(sources/'identity_sources.json')
    for record in identity_sources['assets']:
        original=sources/'upstream'/record['path']
        assert hashlib.sha256(original.read_bytes()).hexdigest()==record['sha256'],original
        role=Path(record['path']).stem
        expected=Image.open(original).convert('RGBA').resize((256,368),Image.Resampling.LANCZOS)
        actual=Image.open(root/f'textures/item/sanguosha/roles/{role}.png').convert('RGBA')
        assert actual.tobytes()==expected.tobytes(),f'Original identity artwork was replaced: {role}'
        for family in ('','inspect/'):
            value=read(root/f'models/item/sanguosha/{family}roles/{role}.json')
            assert value['textures']['back']=='card:item/sanguosha/roles/unknown'
    assert len(cards)==160 and len({c['id'] for c in cards})==160
    for card in cards:
        for family in ('hand','public'):
            read(root/f'items/sanguosha/{family}/{card["id"]:03}.json')
    for path in (root/'font/sanguosha').glob('*.json'):
        for provider in read(path)['providers']:
            if provider['type']=='reference':
                read(resource(provider['id'],'font','.json'))
            elif provider['type']=='bitmap':
                with Image.open(resource(provider['file'],'textures','.png')) as image:
                    rows=provider['chars'];columns=len(rows[0])
                    assert all(len(row)==columns for row in rows),path
                    width,height=image.width/columns,image.height/len(rows)
                    assert width.is_integer() and height.is_integer() and max(width,height)<=256,path
    manifest=read(sources/'glyph_manifest.json')
    def window_glyphs(name,cell):
        glyphs=[];textures=set()
        for provider in read(root/f'font/sanguosha/{name}.json')['providers']:
            if provider['type']!='bitmap':continue
            textures.add(provider['file'])
            with Image.open(resource(provider['file'],'textures','.png')) as image:
                assert (image.width/len(provider['chars'][0]),image.height/len(provider['chars']))==cell,f'{name} must retain source resolution'
            assert provider['height']==9 and provider['ascent']==8
            glyphs.extend(char for row in provider['chars'] for char in row if char!='\0')
        assert len(glyphs)==len(set(glyphs)),f'Duplicate glyph definitions in {name}'
        return set(glyphs),textures
    hero_glyphs,hero_textures=window_glyphs('hero_dialog',(256,46))
    hand_glyphs,hand_textures=window_glyphs('dialog',(256,46))
    inspect_glyphs,inspect_textures=window_glyphs('inspect',(256,23))
    assert hero_textures<=inspect_textures and hand_textures<=inspect_textures,'Window images must be shared'
    assert all(chr(0xE400+manifest['dialog']['codes'][f'{card["id"]:03}']*8+strip) in hand_glyphs for card in cards for strip in range(8))
    assert all(chr(0xA000+index*16+strip) in inspect_glyphs for index in manifest['inspection']['models'].values() for strip in range(16))
    assert manifest['atlas']['tiles']==len(set(manifest['inspection']['models'].values()))
    assert {page['texture'] for page in manifest['atlas']['pages']}<=inspect_textures
    assert all(file.startswith('card:item/sanguosha/heroes/') for file in hero_textures)
    assert all(file.startswith(('card:item/sanguosha/cards/','card:font/sanguosha/pips/')) for file in hand_textures)
    assert not list((root/'textures/font/sanguosha/windows').glob('*.png')),'Duplicate window atlases remain'
    for name,fragments,width in (('dialog',manifest['dialog']['fragments'],54),('inspect',manifest['inspection']['fragments'],110)):
        advances=font_advances('card:sanguosha/'+name)
        assert all(sum(advances[c] for c in text)==width for parts in fragments.values() for text in parts),'Layered card glyph drift'
    for obsolete in ('dialog.png','hero_dialog.png','inspect.png'):
        assert not (root/'textures/font/sanguosha'/obsolete).exists(),f'Obsolete duplicate atlas: {obsolete}'
    backs=read(root/'font/sanguosha/back_dialog.json')
    assert backs['providers'][0]['file']=='card:item/sanguosha/back.png'
    with Image.open(resource(backs['providers'][0]['file'],'textures','.png')).convert('RGBA') as image:
        gaps=backs['providers'][1]['advances']
        for strip in range(8):
            bounds=image.crop((0,strip*46,256,(strip+1)*46)).getchannel('A').getbbox()
            advance=int((bounds[2] if bounds else 0)*9/46+.5)+1
            assert advance+gaps[chr(0xF100+strip)]==54,'Back cards must retain their full click width'
    for path in (root/'textures/item/sanguosha/pips').glob('*.png'):
        with Image.open(path) as image:
            assert image.getpixel((2,2))[3]==0 and image.getpixel((61,101))[3]==0,'Pips must have no background'
    edge=(33,30,24,255)
    for path in [root/'textures/item/sanguosha/back.png',*(root/'textures/item/sanguosha/cards').glob('*.png')]:
        with Image.open(path).convert('RGBA') as image:
            assert image.getchannel('A').getextrema()==(255,255),f'Open face/back silhouette: {path}'
            assert all(image.getpixel(p)==edge for p in ((0,0),(255,0),(0,367),(255,367))),f'Corner bracket or mismatched rim: {path}'
    for card in cards:
        assert read(root/f'items/sanguosha/hand/{card["id"]:03}.json')['swap_animation_scale']==0
    assert all(chr(0xEC00+(hero['id']-1)*8+strip) in hero_glyphs for hero in HEROES for strip in range(8))
    sounds={key:value for key,value in read(root/'sounds.json').items() if key.startswith('sanguosha.')}
    overrides=read(sources/'audio_overrides.json')
    for path in overrides['excluded']:
        assert not (sources/'upstream'/path).exists(),path
        relative=Path(path).relative_to('audio')
        assert not (root/'sounds/sanguosha'/relative).exists(),path
        assert 'sanguosha.'+relative.with_suffix('').as_posix().replace('/','.') not in sounds,path
    for path,record in overrides['replacements'].items():
        assert hashlib.sha256((sources/'upstream'/path).read_bytes()).hexdigest()==record['sha256'],path
    for path in (PACK/'data/sanguosha/function').rglob('*.mcfunction'):
        for sound in re.findall(r'\bplaysound card:(sanguosha\.[a-z0-9_.]+)\b',path.read_text(encoding='utf8')):
            assert sound in sounds,f'Unknown sound event in {path}: {sound}'
    for key,event in sounds.items():
        assert key==key.lower(),key
        for sound in event['sounds']:
            name=sound['name'] if isinstance(sound,dict) else sound
            assert resource(name,'sounds','.ogg').is_file(),name
    ol=read(sources/'ol_audio_sources.json')
    assert ol['game']=='三国杀 OL' and ol['scope']=='new_generals_only'
    new_heroes={h['key'] for h in HEROES[25:]}
    old_skills={s['key'] for h in HEROES[:25] for s in h['skills']}
    assert {r['hero'] for r in ol['assets']}==new_heroes
    assert {r['skill'].split('/',1)[1] for r in ol['assets'] if r['skill'].startswith('death/')}==new_heroes
    for record in ol['assets']:
        assert record['source'].startswith('https://web.sanguosha.com/220/'),record
        assert record['reference'].startswith('https://wiki.biligame.com/sgsol/'),record
        assert record['skill'] not in old_skills,record
        original=sources/record['path']
        assert original.resolve().is_relative_to((sources/'ol').resolve()),original
        assert hashlib.sha256(original.read_bytes()).hexdigest()==record['sha256'],original
        runtime=root/'sounds/sanguosha'/record['destination']
        assert runtime.is_file(),runtime
        sound='sanguosha.'+Path(record['destination']).with_suffix('').as_posix().replace('/','.')
        assert sound in sounds,sound
    panels,rows_checked=inspection_layout()
    runtime_files=[p for folder in ('font/sanguosha','items/sanguosha','models/item/sanguosha','sounds/sanguosha','textures/font/sanguosha','textures/item/sanguosha') for p in (root/folder).rglob('*') if p.is_file()]
    print(json.dumps({'models':len(models),'items':len(items),'cards':160,'hero_portrait_slices':len(HEROES)*8,'sound_events':len(sounds),
                      'runtime_bytes':sum(p.stat().st_size for p in runtime_files),'window_atlas_tiles':manifest['atlas']['tiles'],
                      'window_atlas_pages':len(manifest['atlas']['pages']),'inspection_panels':panels,'inspection_rows':rows_checked,'errors':0}))


if __name__=='__main__':main()
