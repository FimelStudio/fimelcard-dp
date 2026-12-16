"""Check Sanguosha's retained pixels, shared dialog slices and HUD thumbnails."""
import hashlib,json
from PIL import Image,ImageOps
from sanguosha_codegen import RP
from sanguosha_catalog import HEROES,deck,SUITS
from test_texture_sharing import reconstruct


def main():
    root=RP/'assets/card'
    baseline=json.loads((RP/'.source/texture_sharing/baseline.json').read_text(encoding='utf8'))
    manifest=json.loads((RP/'.source/sanguosha/glyph_manifest.json').read_text(encoding='utf8'))
    retained=checks=0
    for name,record in baseline['pngs'].items():
        if '/sanguosha/' not in name or not (RP/name).is_file():continue
        with Image.open(RP/name).convert('RGBA') as image:
            assert list(image.size)==record['size'],name
            assert hashlib.sha256(image.tobytes()).hexdigest()==record['rgba_sha256'],name
        retained+=1
    for card in deck():
        key=f'{card["id"]:03}'
        face=Image.open(root/f'textures/item/sanguosha/cards/{card["key"]}.png').convert('RGBA')
        pip=Image.open(root/f'textures/item/sanguosha/pips/{SUITS[card["suit"]]}_{card["rank"]}.png').convert('RGBA')
        face.alpha_composite(ImageOps.contain(pip,(34,61),Image.Resampling.LANCZOS),(9,9))
        for font,parts,step in [('dialog',manifest['dialog']['fragments'][key],54),('inspect',manifest['inspection']['fragments']['public/'+key],110)]:
            assert reconstruct('card:sanguosha/'+font,parts,256,368,step).tobytes()==face.tobytes(),(key,font)
            checks+=1
    info=manifest['hero_dialog']
    for hero in HEROES:
        face=Image.open(root/f'textures/item/sanguosha/heroes/{hero["key"]}.png').convert('RGBA')
        parts=[chr(info['base']+(hero['id']-1)*8+i)+chr(info['spacing_base']+(hero['id']-1)*8+i) for i in range(8)]
        assert reconstruct('card:sanguosha/hero_dialog',parts,256,368,54).tobytes()==face.tobytes(),hero['key']
        parts=manifest['inspection']['fragments']['heroes/'+hero['key']]
        assert reconstruct('card:sanguosha/inspect',parts,256,368,110).tobytes()==face.tobytes(),hero['key']
        checks+=2
    for name,digest in baseline['overflow_files'].items():
        assert hashlib.sha256((RP/name).read_bytes()).hexdigest()==digest,name
        checks+=1
    for role in ('landlord','farmer'):
        name='roles/'+role
        image=root/f'textures/item/sanguosha/{name}.png'
        face=Image.open(image).convert('RGBA')
        assert face.size==(256,368),role
        assert reconstruct('card:sanguosha/inspect',manifest['inspection']['fragments'][name],256,368,110).tobytes()==face.tobytes(),role
        for prefix in ('','inspect/'):
            item=json.loads((root/f'items/sanguosha/{prefix}{name}.json').read_text(encoding='utf8'))
            assert item['model']['model']=='card:item/sanguosha/'+prefix+name
            model=json.loads((root/f'models/item/sanguosha/{prefix}{name}.json').read_text(encoding='utf8'))
            assert model['textures']['front']=='card:item/sanguosha/'+name
            assert model['textures']['back']=='card:item/sanguosha/roles/unknown'
        checks+=3
    print(json.dumps(dict(retained_images=retained,shared_image_checks=checks,heroes=len(HEROES),errors=0)))


if __name__=='__main__':main()
