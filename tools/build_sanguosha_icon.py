"""三国杀简约矢量图标，同步游戏、规则与每行五个的总览。"""
import base64,hashlib,json,math
from PIL import Image
from sanguosha_codegen import PACK,RP
from build_splendor_icon import render
from game_picker_ui import ICON_PITCH,build_fonts


def build():
    source=PACK/'tools/sanguosha_icon.svg'
    artwork=RP/'.source/sanguosha/upstream/image/big-card/slash.png'
    data_uri='data:image/png;base64,'+base64.b64encode(artwork.read_bytes()).decode('ascii')
    template=source.read_text(encoding='utf8')
    assert template.count('<!-- slash-art -->')==1
    svg=template.replace('<!-- slash-art -->',f'<image x="0" y="0" width="200" height="290" filter="url(#goldInk)" href="{data_uri}"/>')
    rendered=RP/'.source/sanguosha/icon.svg';rendered.parent.mkdir(parents=True,exist_ok=True)
    rendered.write_text(svg,encoding='utf8')
    icon=render(rendered)
    card=RP/'assets/card'
    folders=[PACK/'docs/game-icons',PACK/'docs/releases/rules/images/icons',RP/'.source/sanguosha']
    for folder in folders:
        folder.mkdir(parents=True,exist_ok=True)
        (folder/('icon.svg' if folder.name=='sanguosha' else '24.svg')).write_text(svg,encoding='utf8')
        icon.save(folder/('icon.png' if folder.name=='sanguosha' else '24.png'))
    target=card/'textures/gui/game_icons/24.png';target.parent.mkdir(parents=True,exist_ok=True);icon.save(target)
    manifest=RP/'.source/sanguosha/icon.json'
    manifest.write_text(json.dumps({'game':24,'title':'三国杀','source':'tools/sanguosha_icon.svg','artwork':'upstream/image/big-card/slash.png','artwork_sha256':hashlib.sha256(artwork.read_bytes()).hexdigest(),'style':'原画暖金墨迹、暗红底、无卡框与装饰外框'},ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    font=card/'font/game_icons.json';data=json.loads(font.read_text(encoding='utf8'))
    data['providers']=[p for p in data['providers'] if p.get('file')!='card:gui/game_icons/24.png']
    data['providers'].append({'type':'bitmap','file':'card:gui/game_icons/24.png','height':9,'ascent':8,'chars':[chr(0xE600+24*8+i) for i in range(8)]})
    spacing=next(p for p in data['providers'] if p['type']=='space')['advances']
    for i in range(8):
        bbox=icon.crop((0,i*32,256,(i+1)*32)).getchannel('A').getbbox()
        width=math.floor((bbox[2] if bbox else 0)*9/32+.5)+1
        spacing[chr(0xE800+24*8+i)]=ICON_PITCH-width
    font.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    build_fonts()
    for folder in folders[:2]:
        files=sorted((p for p in folder.glob('*.png') if p.stem.isdecimal()),key=lambda p:int(p.stem))
        preview=Image.new('RGBA',(1280,math.ceil(len(files)/5)*256),'#151725')
        for i,path in enumerate(files):
            with Image.open(path) as image:preview.alpha_composite(image.convert('RGBA').resize((256,256),Image.Resampling.LANCZOS),((i%5)*256,(i//5)*256))
        preview.save(folder/'preview.png')
    print('Updated Sanguosha vector icon, resource pack and five-column previews.')


if __name__=='__main__':build()
