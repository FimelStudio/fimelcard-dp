"""Check shared source pixels, composed glyphs, privacy, upload bounds and links."""
from functools import lru_cache
from pathlib import Path
import argparse,hashlib,io,json,math,zipfile
from PIL import Image,ImageDraw
from boardgame_assets import CARD,RP,PACK
from audit_texture_sharing import audit
from sanguosha_catalog import deck,SUITS
from build_love_letter_shared import fragments

checks=0
def check(value,name):
    global checks
    assert value,name
    checks+=1

def read(path):return json.loads(path.read_text(encoding='utf8'))
def resource(identifier,kind='textures',suffix=''):
    ns,name=identifier.split(':',1)
    return RP/'assets'/ns/kind/(name+suffix)

@lru_cache(None)
def bitmap(file):
    path=resource(file)
    if path.is_file():return Image.open(path).convert('RGBA')
    version=PACK.parents[3]
    with zipfile.ZipFile(version/(version.name+'.jar')) as client:
        return Image.open(io.BytesIO(client.read(path.relative_to(RP).as_posix()))).convert('RGBA')

@lru_cache(None)
def glyphs(font):
    found={}
    for provider in read(resource(font,'font','.json'))['providers']:
        if provider['type']=='space':
            for char,advance in provider['advances'].items():found.setdefault(char,{'advance':advance})
        elif provider['type']=='bitmap':
            image=bitmap(provider['file']);rows=provider['chars'];w=image.width//len(rows[0]);h=image.height//len(rows)
            for y,row in enumerate(rows):
                for x,char in enumerate(row):
                    if char=='\0':continue
                    strip=image.crop((x*w,y*h,(x+1)*w,(y+1)*h));bounds=strip.getchannel('A').getbbox()
                    advance=math.floor((bounds[2] if bounds else 0)*provider['height']/h+.5)+1
                    found.setdefault(char,{'advance':advance,'image':strip,'scale':h/provider['height']})
    return found


def reconstruct(font,parts,width,height,step):
    table=glyphs(font);canvas=Image.new('RGBA',(width,height));row_height=height//len(parts)
    for row,part in enumerate(parts):
        x=0
        for char in part:
            item=table[char]
            if 'image' in item:
                check(abs(x)<1e-7,'Every layer starts at the same x')
                check(item['image'].size==(width,row_height),'Full source-resolution strip')
                canvas.alpha_composite(item['image'],(0,row*row_height))
            x+=item['advance']
        check(x==step,'Constant full-card click width')
    return canvas


def main():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--baseline',type=Path,default=RP/'.source/texture_sharing/baseline.json');parser.add_argument('--output',type=Path,default=RP/'.source/texture_sharing/verification.json');args=parser.parse_args()
    report=audit();check(not report['missing_references'],report['missing_references'])
    # Validate every font in the pack, including those outside the four games.
    cells=0
    for path in (RP/'assets').glob('*/font/**/*.json'):
        for provider in read(path)['providers']:
            if provider['type']=='reference':
                ns=provider['id'].split(':')[0]
                if ns!='minecraft':check(resource(provider['id'],'font','.json').is_file(),'Font reference '+str(path))
            if provider['type']!='bitmap':continue
            image=bitmap(provider['file']);rows=provider['chars']
            check(all(len(row)==len(rows[0]) for row in rows),'Rectangular character grid')
            check(image.width%len(rows[0])==0 and image.height%len(rows)==0,'Integer source cells')
            check(max(image.width//len(rows[0]),image.height//len(rows))<=256,'Native glyph upload bound '+str(path))
            check(provider.get('ascent',7)<=provider.get('height',8),'Native ascent bound')
            cells+=sum(char!='\0' for row in rows for char in row)
    before=read(args.baseline)
    # Compare retained runtime pixels with the portable pre-optimization audit.
    retained=0;current={i['path']:i for i in report['images']}
    for path,old in before['pngs'].items():
        if path not in current:continue
        new=current[path]
        check(old['size']==new['size'] and old['rgba_sha256']==new['rgba_sha256'],'Retained high-resolution pixels '+path)
        retained+=1
    manifest=read(RP/'.source/sanguosha/glyph_manifest.json')
    blank=glyphs('card:sanguosha/inspect')[manifest['inspection']['blank']]
    check(blank=={'advance':110},'Inspection blank has no bitmap collision')
    for card in deck():
        key=f'{card["id"]:03}';face=Image.open(CARD/f'textures/item/sanguosha/cards/{card["key"]}.png').convert('RGBA')
        pip=Image.open(CARD/f'textures/item/sanguosha/pips/{SUITS[card["suit"]]}_{card["rank"]}.png').convert('RGBA')
        from PIL import ImageOps
        face.alpha_composite(ImageOps.contain(pip,(34,61),Image.Resampling.LANCZOS),(9,9))
        for font,parts,step in (('dialog',manifest['dialog']['fragments'][key],54),('inspect',manifest['inspection']['fragments']['public/'+key],110)):
            actual=reconstruct('card:sanguosha/'+font,parts,256,368,step)
            check(actual.tobytes()==face.tobytes(),'Physical card face/pips '+key+' '+font)
    for path,digest in before['overflow_files'].items():
        check(hashlib.sha256((RP/path).read_bytes()).hexdigest()==digest,'Overflow HUD thumbnail and fonts unchanged: '+path)
    from build_love_letter_assets import ROLES
    current_font=read(CARD/'font/love_letter/dialog.json')
    check(-current_font['providers'][0]['ascent']==45-before['love_letter_dialog_ascent'],'Love Letter card vertical placement unchanged')
    for i,role in enumerate(ROLES):
        source=bitmap('card:item/love_letter/'+role+'.png')
        actual=reconstruct('card:love_letter/dialog',fragments(i),256,384,37)
        check(actual.tobytes()==source.tobytes(),'Love Letter full-resolution face '+role)
        selected=reconstruct('card:love_letter/dialog_selected',fragments(i),256,384,37)
        digest=before['pngs']['assets/card/textures/item/love_letter/'+role+'_selected.png']['rgba_sha256']
        check(hashlib.sha256(selected.tobytes()).hexdigest()==digest,'Exact selection border '+role)
    base=read(CARD/'models/item/skull/hand_base.json');old=read(CARD/'models/item/fake_card.json')
    check(base['display']==old['display'],'Skull hand poses unchanged')
    check([{k:v for k,v in e.items() if k!='faces'} for e in base['elements']]==[{k:v for k,v in e.items() if k!='faces'} for e in old['elements']],'Skull hand mesh unchanged')
    for seat in range(1,9):
        for kind in ('flower','skull','back'):
            path=f'skull/set{seat}/{kind}'
            model=read(CARD/f'models/item/{path}.json')
            check(model['textures']['front']=='card:item/'+path,'Skull uses original full-resolution front')
            check(model['textures']['back']==f'card:item/skull/set{seat}/back','Skull uses correct seat back')
            item=read(CARD/f'items/{path}.json')['model']
            check(item['cases'][0]['model']['model']==f'card:item/skull/set{seat}/back','Skull third-person privacy')
            check(not (CARD/f'textures/item/{path}_hand.png').exists(),'Duplicate padded hand texture removed')
    check(not list((CARD/'textures/font/splendor').rglob('*.png')),'Retired Splendor card thumbnails removed')
    from build_splendor_assets import TOKEN_ITEMS
    for variant,height in (('',16),('/small',10),('/cards',20)):
        font=read(CARD/f'font/splendor{variant}.json')
        check(len(font['providers'])==6,'Only live gem glyphs')
        for i,(provider,item) in enumerate(zip(font['providers'],TOKEN_ITEMS)):
            check(provider=={'type':'bitmap','file':f'minecraft:item/{item}.png','height':height,'ascent':height-2,'chars':[chr(0xE980+i)]},'Splendor keeps original vanilla HUD mineral '+item)
    negative=read(CARD/'font/splendor/hud_neg.json')['providers'][0]['advances']
    for char,advance in negative.items():check(advance==-glyphs('card:splendor/small')[char]['advance']/2,'BetterTitle doubled negative-width alignment')
    output={'checks':checks,'all_font_glyphs':cells,'retained_pngs_identical':retained,'missing_references':0,'png_bytes':report['runtime_png_bytes']}
    print(json.dumps(output));args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_bytes((json.dumps(output,indent=2)+'\n').encode('utf8'))


if __name__=='__main__':main()
