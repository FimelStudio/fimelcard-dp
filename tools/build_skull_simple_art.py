"""Editable vector-style Skull emblems, with dedicated small GUI icons."""
from pathlib import Path
import json, math, shutil
from PIL import Image, ImageDraw
from fix_table_card_models import roots

PACK=Path(__file__).resolve().parents[1]
SOURCE=PACK/'docs/skull-art/simple'
PALETTES=['#E8A023','#D64A5C','#8F67D6','#259A83','#DD679E','#E3B52C','#ED6847','#548BE0']
INK='#23323E'
PAPER='#FFF5DD'


class Scene:
    def __init__(self,w,h):
        self.w,self.h=w,h; self.image=Image.new('RGBA',(w*4,h*4));self.draw=ImageDraw.Draw(self.image);self.svg=[]
    def ellipse(self,box,fill):
        self.draw.ellipse(tuple(round(v*4) for v in box),fill=fill)
        x,y,r,b=box;self.svg.append(f'<ellipse cx="{(x+r)/2}" cy="{(y+b)/2}" rx="{(r-x)/2}" ry="{(b-y)/2}" fill="{fill}"/>')
    def rect(self,box,fill,radius=0):
        self.draw.rounded_rectangle(tuple(round(v*4) for v in box),radius=round(radius*4),fill=fill)
        x,y,r,b=box;self.svg.append(f'<rect x="{x}" y="{y}" width="{r-x}" height="{b-y}" rx="{radius}" fill="{fill}"/>')
    def polygon(self,points,fill):
        self.draw.polygon([(round(x*4),round(y*4)) for x,y in points],fill=fill)
        self.svg.append('<polygon points="'+' '.join(f'{x},{y}' for x,y in points)+f'" fill="{fill}"/>')
    def save(self,path):
        path.parent.mkdir(parents=True,exist_ok=True)
        self.image.resize((self.w,self.h),Image.Resampling.LANCZOS).save(path.with_suffix('.png'))
        path.with_suffix('.svg').write_text(f'<svg xmlns="http://www.w3.org/2000/svg" width="{self.w}" height="{self.h}" viewBox="0 0 {self.w} {self.h}">'+''.join(self.svg)+'</svg>\n',encoding='utf8')


def flower(s,cx,cy,r,seat,color):
    if seat==4:
        s.polygon([(cx-r*.15,cy+r),(cx+r*.15,cy+r),(cx+r*.1,cy)],'#259A83')
        s.polygon([(cx-r*.15,cy+r*.55),(cx-r*.75,cy+r*.1),(cx-r*.7,cy+r*.8)],'#259A83')
        s.polygon([(cx-r*.7,cy-r*.8),(cx+r*.8,cy-r),(cx+r*.4,cy+r*.4),(cx-r*.15,cy+r*.5)],color)
        s.ellipse((cx-r*.22,cy-r*.72,cx+r*.22,cy+r*.2),PAPER)
        return
    petals={1:12,2:5,3:8,5:8,6:12,7:5,8:5}[seat]
    for i in range(petals):
        a=2*math.pi*i/petals-math.pi/2
        if seat in (3,6,8):
            inner=.48 if seat!=8 else .30
            pts=[(cx+math.cos(a-.3)*r*inner,cy+math.sin(a-.3)*r*inner),
                 (cx+math.cos(a)*r,cy+math.sin(a)*r),
                 (cx+math.cos(a+.3)*r*inner,cy+math.sin(a+.3)*r*inner), (cx,cy)]
            s.polygon(pts,color)
        else:
            d=.57*r; pr=(.4 if petals<=5 else .30)*r
            x,y=cx+math.cos(a)*d,cy+math.sin(a)*d
            s.ellipse((x-pr,y-pr,x+pr,y+pr),color)
    center=.40 if seat==6 else .24
    s.ellipse((cx-r*center,cy-r*center,cx+r*center,cy+r*center),INK if seat in (2,6) else PAPER)
    if seat in (2,7):
        s.ellipse((cx-r*.12,cy-r*.12,cx+r*.12,cy+r*.12),PAPER)


def emblem(s,cx,cy,r,seat,kind,color):
    if kind=='flower':flower(s,cx,cy,r,seat,color);return
    if kind=='back':
        s.polygon([(cx,cy-r*.85),(cx+r*.65,cy),(cx,cy+r*.85),(cx-r*.65,cy)],color)
        s.polygon([(cx,cy-r*.35),(cx+r*.25,cy),(cx,cy+r*.35),(cx-r*.25,cy)],INK)
        return
    s.ellipse((cx-r*.85,cy-r*.92,cx+r*.85,cy+r*.45),PAPER)
    s.rect((cx-r*.53,cy-r*.05,cx+r*.53,cy+r*.85),PAPER,r*.12)
    s.rect((cx-r*.7,cy-r*.64,cx+r*.7,cy-r*.39),color,r*.05)
    for dx in (-.36,.36):s.ellipse((cx+r*(dx-.22),cy-r*.27,cx+r*(dx+.22),cy+r*.18),INK)
    s.polygon([(cx,cy+r*.16),(cx-r*.14,cy+r*.39),(cx+r*.14,cy+r*.39)],INK)
    for dx in (-.18,.18):s.rect((cx+r*(dx-.045),cy+r*.55,cx+r*(dx+.045),cy+r*.86),INK)


def build():
    SOURCE.mkdir(parents=True,exist_ok=True)
    for seat,color in enumerate(PALETTES,1):
        for kind in ('flower','skull','back'):
            card=Scene(256,384)
            card.rect((0,0,256,384),INK,20)
            card.rect((8,8,248,376),color,16)
            card.rect((18,18,238,366),PAPER,12)
            card.ellipse((30,94,226,290),INK)
            emblem(card,128,192,82,seat,kind,color)
            # A short top/bottom mark identifies the set without fine ornament.
            card.rect((90,38,166,50),color,6);card.rect((90,334,166,346),color,6)
            card.save(SOURCE/f'set{seat}-{kind}')
            gui=Scene(64,64)
            gui.rect((2,2,62,62),color,10);gui.rect((6,6,58,58),INK,7)
            emblem(gui,32,32,24,seat,kind,color)
            gui.save(SOURCE/f'set{seat}-{kind}-gui')
    for root in roots():
        for seat in range(1,9):
            for kind in ('flower','skull','back'):
                out=root/f'textures/item/skull/set{seat}/{kind}.png';out.parent.mkdir(parents=True,exist_ok=True)
                shutil.copyfile(SOURCE/f'set{seat}-{kind}.png',out)
                shutil.copyfile(SOURCE/f'set{seat}-{kind}-gui.png',out.with_name(kind+'_gui.png'))
                model=root/f'models/item/skull/set{seat}/{kind}_gui.json'
                model.write_text(json.dumps({'parent':'minecraft:item/generated','gui_light':'front',
                    'textures':{'layer0':f'card:item/skull/set{seat}/{kind}_gui'}},indent=2)+'\n',encoding='utf8')
                path=root/f'items/skull/set{seat}/{kind}.json'
                item=json.loads(path.read_text(encoding='utf8'));cases=item['model']['cases']
                cases[:]=[c for c in cases if c['when']!='gui']
                cases.insert(0,{'when':'gui','model':{'type':'minecraft:model','model':f'card:item/skull/set{seat}/{kind}_gui'}})
                path.write_text(json.dumps(item,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    preview=Image.new('RGB',(8*140,250),'#24313b')
    for seat in range(1,9):
        for j,kind in enumerate(('flower','skull')):
            im=Image.open(SOURCE/f'set{seat}-{kind}.png').resize((62,93),Image.Resampling.LANCZOS)
            preview.paste(im,((seat-1)*140+6+j*66,10))
            im=Image.open(SOURCE/f'set{seat}-{kind}-gui.png')
            preview.paste(im,((seat-1)*140+6+j*66,118),im)
            tiny=im.resize((16,16),Image.Resampling.LANCZOS).resize((48,48),Image.Resampling.NEAREST)
            preview.paste(tiny,((seat-1)*140+14+j*66,194),tiny)
    preview.save(SOURCE/'preview.png')


if __name__=='__main__':build()
