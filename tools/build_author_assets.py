"""作者窗口的小尺寸图片字体；原件保存在资源包.source/authors中。"""
from pathlib import Path
import argparse
import hashlib
import json
import shutil
from PIL import Image,ImageOps

PACK=Path(__file__).resolve().parents[1]
RP=PACK.parents[3]/'resourcepacks/fimelcard-rp'
SOURCE=RP/'.source/authors'
BILIBILI='''<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 16 16">
<rect width="16" height="16" rx="3" fill="#fb7299"/>
<g fill="none" stroke="white" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round">
<path d="M5 3l1.7 1.7M11 3L9.3 4.7"/><rect x="3.5" y="4.8" width="9" height="6.6" rx="1.3"/>
<path d="M5.7 7.2v1.5M10.3 7.2v1.5M6.3 12.7h3.4"/></g></svg>'''


def save(image,name):
    path=RP/f'assets/card/textures/gui/authors/{name}.png'
    path.parent.mkdir(parents=True,exist_ok=True)
    image.save(path,optimize=True)


def build(import_logos=None):
    original=SOURCE/'original';original.mkdir(parents=True,exist_ok=True)
    if import_logos:
        for name,filename in (('studio','FIMEL STUDIO.png'),('qq','qq.png'),('discord','discord.png')):
            shutil.copy2(Path(import_logos)/filename,original/(name+'.png'))
    for name in ('studio','qq','discord'):
        assert (original/(name+'.png')).is_file(),f'Import supplied logos first: {name}'
    with Image.open(original/'studio.png') as image:
        image=image.convert('RGBA')
        # Ignore the original's almost transparent full-canvas export noise.
        box=image.getchannel('A').point(lambda a:255 if a>16 else 0).getbbox()
        assert box
        left,top,right,bottom=box
        image=image.crop((max(0,left-8),max(0,top-8),min(image.width,right+8),min(image.height,bottom+8)))
        image=ImageOps.contain(image,(248,88),Image.Resampling.LANCZOS)
        canvas=Image.new('RGBA',(256,96));canvas.alpha_composite(image,((256-image.width)//2,(96-image.height)//2))
        save(canvas,'studio')
    for name in ('qq','discord'):
        with Image.open(original/(name+'.png')) as image:
            assert image.size==(16,16)
            save(image.convert('RGBA'),name)
    svg=SOURCE/'bilibili.svg';svg.write_bytes(BILIBILI.encode('utf8'))
    png=SOURCE/'bilibili.png';digest=hashlib.sha256(svg.read_bytes()).hexdigest()
    meta=SOURCE/'bilibili.json'
    previous=json.loads(meta.read_text(encoding='utf8')) if meta.exists() else {}
    if not png.exists() or previous.get('sha256')!=digest:
        # Reuse the repository's native SVG renderer, with an isolated browser profile.
        from build_splendor_icon import render
        render(svg).resize((16,16),Image.Resampling.LANCZOS).save(png,optimize=True)
        meta.write_bytes((json.dumps({'sha256':digest,'source':'bilibili.svg','size':[16,16]},indent=2)+'\n').encode('utf8'))
    with Image.open(png) as image:save(image.convert('RGBA'),'bilibili')
    providers=[]
    for name,char,height in (('studio','\ue900',40),('studio','\ue901',9),('qq','\ue902',9),('discord','\ue903',9),('bilibili','\ue904',9)):
        providers.append({'type':'bitmap','file':f'card:gui/authors/{name}.png','height':height,'ascent':8,'chars':[char]})
    providers.append({'type':'space','advances':{'\uefff':0}})
    path=RP/'assets/card/font/authors.json';path.parent.mkdir(parents=True,exist_ok=True)
    path.write_bytes((json.dumps({'providers':providers},ensure_ascii=False,indent=2)+'\n').encode('utf8'))
    print('Author assets: studio 256x96, three social icons 16x16; every glyph cell <=256x256.')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--import-logos',type=Path,help='Import the user-supplied logo directory once; later builds use project sources.')
    build(parser.parse_args().import_logos)
