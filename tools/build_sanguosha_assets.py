"""三国杀原画适配、共享牌模型、手牌字体、勾玉与配音。

牌名与关键数字保留，移除牌面详细规则；256px 以上的原画仅用于物品，
文字字形另外缩小或切片。所有字号配独立负宽字库，不修改 BetterTitle。
"""
from pathlib import Path
from PIL import Image,ImageDraw,ImageFont,ImageOps
import argparse
import hashlib
import json
import math
import re
import shutil
import copy
import subprocess
from concurrent.futures import ThreadPoolExecutor
from sanguosha_catalog import CARDS,HEROES,DISPLAY_HEROES,SKILLS,ROLE_NAMES,deck,SUITS,RANKS
from sanguosha_codegen import INSPECT_TEXT_COLUMNS,INSPECT_TEXT_ADVANCE,INSPECT_PADDING_BASE

PACK=Path(__file__).resolve().parents[1]
RP=PACK.parents[3]/'resourcepacks/fimelcard-rp'
ROOT=RP/'.source/sanguosha'
SOURCE=ROOT/'upstream'
ASSETS=RP/'assets/card'
LANCZOS=Image.Resampling.LANCZOS


def write_json(path,value):
    path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(json.dumps(value,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf8')


def font(size,bold=False):
    return ImageFont.truetype('C:/Windows/Fonts/msyhbd.ttc' if bold else 'C:/Windows/Fonts/msyh.ttc',size)


def save_png(path,im):
    """Lossless output; opaque RGB needs no redundant alpha channel."""
    path.parent.mkdir(parents=True,exist_ok=True)
    stored=im.convert('RGB') if im.mode=='RGBA' and im.getchannel('A').getextrema()==(255,255) else im
    stored.save(path,optimize=True,compress_level=9)


def save_texture(name,im):
    target=ASSETS/f'textures/item/sanguosha/{name}.png'
    save_png(target,im)
    return im


def identity_face(role):
    """原版身份牌完整牌面／牌背，只适配现有模型的纹理尺寸。"""
    return Image.open(SOURCE/f'identity/{role}.png').convert('RGBA').resize((256,368),LANCZOS)


def card_edge(content):
    """A closed, opaque rim shared by the face, back and model side walls."""
    im=Image.new('RGBA',(256,368),'#211e18')
    im.alpha_composite(content.resize((248,360),LANCZOS),(4,4))
    return im


def landlord_face(role):
    """Original vector-style role art, matching the generated team cards."""
    landlord=role=='landlord'
    name='地主' if landlord else '农民'
    ink='#361f23' if landlord else '#172d29'
    accent='#cf6151' if landlord else '#71ae79'
    gold='#e1c17b'
    im=Image.new('RGBA',(256,368),'#211e18');d=ImageDraw.Draw(im)
    d.rounded_rectangle((4,4,251,363),radius=15,fill=ink,outline=gold,width=3)
    d.rounded_rectangle((12,12,243,355),radius=10,outline=accent,width=2)
    # Repeated fine lines stay subdued behind the large, legible role name.
    for y in range(30,345,22):
        d.line((24,y,232,y),fill='#492d30' if landlord else '#203c34',width=1)
    d.ellipse((75,35,181,141),fill=ink,outline=gold,width=2)
    if landlord:
        d.polygon([(93,101),(87,68),(110,83),(128,57),(146,83),(169,68),(163,101)],fill=gold)
        d.rounded_rectangle((94,106,162,114),radius=3,fill=gold)
        for x,y in ((87,64),(128,53),(169,64)):d.ellipse((x-4,y-4,x+4,y+4),fill=accent)
    else:
        d.line((128,120,128,57),fill=gold,width=3)
        for y in (68,83,98):
            d.ellipse((107,y-10,124,y+3),fill=gold)
            d.ellipse((132,y-10,149,y+3),fill=gold)
            d.line((115,y+2,128,y+12),fill=gold,width=2)
            d.line((141,y+2,128,y+12),fill=gold,width=2)
    d.text((128,196),name,font=font(66,True),anchor='mm',fill='#fff0ca')
    d.line((52,248,204,248),fill=accent,width=2)
    d.text((128,277),'飞扬 · 跋扈' if landlord else '共苦',font=font(22,True),anchor='mm',fill=gold)
    d.text((128,328),'斗地主',font=font(20,True),anchor='mm',fill=accent)
    return im


def artwork():
    faces={}
    for key,card in CARDS.items():
        original=Image.open(SOURCE/f'image/big-card/{key}.png').convert('RGBA')
        if key in ('slash','fire_slash','thunder_slash','jink','peach','analeptic'):
            im=original.resize((256,368),LANCZOS)
        else:
            # Preserve the original title strip and border; the rules paragraph
            # below the illustration is replaced by an enlarged illustration.
            im=original.copy()
            im.paste(original.crop((17,50,183,171)).resize((166,212),LANCZOS),(17,50))
            im=im.resize((256,368),LANCZOS)
            if card['category'] in ('weapon','offhorse','defhorse'):
                d=ImageDraw.Draw(im)
                text='攻击范围 '+str(card['range']) if card['category']=='weapon' else ('距离 −1' if card['category']=='offhorse' else '距离 +1')
                d.rounded_rectangle((30,301,226,343),radius=10,fill='#efe2c4',outline='#a68a51',width=2)
                d.text((128,322),text,font=font(21,True),fill='#30261d',anchor='mm')
        # The upstream outer frame includes gold corner brackets. Keep the
        # illustration/title, replace that frame with the same rim as the back.
        im=card_edge(im.crop((round(11*256/200),round(12*368/290),round(189*256/200),round(278*368/290))))
        faces['cards/'+key]=save_texture('cards/'+key,im)
    for hero in HEROES:
        original=Image.open(SOURCE/f'image/fullskin/generals/full/{hero["key"]}.png').convert('RGBA')
        im=ImageOps.fit(original,(256,368),method=LANCZOS)
        d=ImageDraw.Draw(im);d.rounded_rectangle((2,2,253,365),radius=12,outline='#dfbf68',width=4)
        d.rounded_rectangle((12,307,244,355),radius=10,fill='#171d20d9',outline='#dfbf68',width=2)
        d.text((128,330),hero['name'],font=font(27,True),fill='#ffedb7',anchor='mm')
        faces['heroes/'+hero['key']]=save_texture('heroes/'+hero['key'],im)
    back=Image.open(SOURCE/'image/system/card-back.png').convert('RGBA')
    back=card_edge(back.crop((4,4,back.width-4,back.height-4)))
    faces['back']=save_texture('back',back)
    for role in ('lord','loyalist','rebel','renegade','unknown','red','blue','red_commander','blue_commander','red_vanguard','blue_vanguard'):
        if role in ('lord','loyalist','rebel','renegade','unknown'):
            faces['roles/'+role]=save_texture('roles/'+role,identity_face(role))
            continue
        im=Image.new('RGBA',(256,368),'#192731');d=ImageDraw.Draw(im)
        color='#da5b4a' if role.startswith('red') else '#4aa9d1' if role.startswith('blue') else '#dfbf68'
        d.rounded_rectangle((5,5,250,362),radius=14,outline=color,width=6)
        name=('主帅' if role.endswith('commander') else '先锋' if role.endswith('vanguard') else '队员')
        d.text((128,155),name,font=font(48,True),anchor='mm',fill=color)
        d.text((128,225),'红队' if role.startswith('red') else '蓝队',font=font(31,True),anchor='mm',fill='#f4e6bf')
        faces['roles/'+role]=save_texture('roles/'+role,im)
    for maximum in range(3,6):
        for hp in range(maximum+1):
            im=Image.new('RGBA',(128,256),'#17251b');d=ImageDraw.Draw(im)
            d.rounded_rectangle((2,2,125,253),radius=12,outline='#a5aa67',width=3)
            for i in range(maximum):
                sprite=Image.open(SOURCE/f'image/fullskin/system/magatamas/{4 if i<hp else 0}.png').convert('RGBA')
                sprite=ImageOps.contain(sprite,(40,40),LANCZOS)
                im.alpha_composite(sprite,((128-sprite.width)//2,12+i*45))
            faces[f'health/{maximum}_{hp}']=save_texture(f'health/{maximum}_{hp}',im)
    # Append: existing glyph indices must stay stable, including health cards.
    for role in ('landlord','farmer'):
        faces['roles/'+role]=save_texture('roles/'+role,landlord_face(role))
    return faces


def pips():
    images={}
    for suit in SUITS:
        icon=Image.open(SOURCE/f'image/system/cardsuit/{suit}.png').convert('RGBA')
        icon=ImageOps.contain(icon,(42,42),LANCZOS)
        for rank in range(1,14):
            im=Image.new('RGBA',(64,104));d=ImageDraw.Draw(im)
            d.text((32,29),RANKS[rank],font=font(35,True),anchor='mm',fill='#b12428' if suit in ('heart','diamond') else '#202329')
            im.alpha_composite(icon,((64-icon.width)//2,55))
            images[suit+'_'+str(rank)]=save_texture('pips/'+suit+'_'+str(rank),im)
    return images


def models(faces):
    original=json.loads((ASSETS/'models/item/fake_card.json').read_text(encoding='utf8'))
    save_texture('edge',Image.new('RGBA',(4,4),'#211e18'))
    base={'gui_light':'front','textures':{'front':'card:item/sanguosha/back','back':'card:item/sanguosha/back','edge':'card:item/sanguosha/edge','pip':'card:item/sanguosha/pips/spade_1','particle':'#front'},
          'display':original['display'],'elements':[
              {'from':[3,0,7.9],'to':[13,16,8.1],'faces':{'north':{'uv':[0,0,16,16],'texture':'#front'},'south':{'uv':[0,0,16,16],'texture':'#back'},
                  **{side:{'uv':[0,0,16,16],'texture':'#edge'} for side in ('up','down','east','west')}}}]}
    # A separate overlay adds the physical card's suit and rank without making
    # 160 copies of its illustration. Offset avoids coplanar flicker.
    pip={'from':[11.35,12.65,7.87],'to':[12.8,15.65,7.88],
         'faces':{'north':{'uv':[0,0,16,16],'texture':'#pip'}}}
    def model(name,obj,private=False):
        write_json(ASSETS/f'models/item/sanguosha/{name}.json',obj)
        visible={'type':'minecraft:model','model':f'card:item/sanguosha/{name}'}
        definition={'model':{'type':'minecraft:select','property':'minecraft:display_context','cases':[{'when':['gui','firstperson_righthand','firstperson_lefthand'],'model':visible}],
                             'fallback':{'type':'minecraft:model','model':'card:item/sanguosha/back'}}} if private else {'model':visible}
        if private:definition['swap_animation_scale']=0
        write_json(ASSETS/f'items/sanguosha/{name}.json',definition)
    model('base',base)
    pip_base=dict(base,elements=base['elements']+[pip])
    model('physical_base',pip_base)
    inspection=copy.deepcopy(base)
    inspection['display']['gui']={'rotation':[0,180,0],'translation':[0,0,0],'scale':[4,4,4]}
    inspection['elements'][0]['from']=[-3,-8,7.9]
    inspection['elements'][0]['to']=[19,24,8.1]
    model('inspection_base',inspection)
    inspection_physical=copy.deepcopy(inspection)
    enlarged=copy.deepcopy(pip)
    enlarged['from']=[15.37,17.3,7.87];enlarged['to']=[18.56,23.3,7.88]
    inspection_physical['elements'].append(enlarged)
    model('inspection_physical_base',inspection_physical)
    for name in faces:
        textures={'front':'card:item/sanguosha/'+name}
        if name.startswith('roles/'):textures['back']='card:item/sanguosha/roles/unknown'
        model(name,{'parent':'card:item/sanguosha/base','textures':textures})
        model('inspect/'+name,{'parent':'card:item/sanguosha/inspection_base','textures':textures})
    for card in deck():
        obj={'parent':'card:item/sanguosha/physical_base','textures':{'front':'card:item/sanguosha/cards/'+card['key'],'pip':f'card:item/sanguosha/pips/{SUITS[card["suit"]]}_{card["rank"]}'}}
        model(f'hand/{card["id"]:03}',obj,private=True)
        model(f'public/{card["id"]:03}',obj)
        model(f'inspect/public/{card["id"]:03}',dict(obj,parent='card:item/sanguosha/inspection_physical_base'))
    model('box',{'textures':{'front':'card:item/sanguosha/back','particle':'#front'},'elements':[{'from':[3,0,1],'to':[13,3,15],
         'faces':{side:{'texture':'#front','uv':[0,0,16,16]} for side in ('up','down','north','south','east','west')}}]})
    for capacity in (4,8):
        model('board_'+str(capacity),{'textures':{'cloth':f'card:item/sanguosha/board_{capacity}','particle':'#cloth'},'elements':[{'from':[0,7.98,0],'to':[16,8,16],'faces':{'up':{'uv':[0,0,16,16],'texture':'#cloth'}}}]})


def bitmap_font(name,texture,chars,height,ascent,advances=None):
    providers=[{'type':'bitmap','file':texture,'height':height,'ascent':ascent,'chars':chars}]
    if advances:providers.append({'type':'space','advances':advances})
    providers.append({'type':'reference','id':'minecraft:default_mod'})
    write_json(ASSETS/f'font/sanguosha/{name}.json',{'providers':providers})


def window_fonts(faces,cards,pip_images):
    # Models and fonts read the very same full-resolution PNG. Glyph cells
    # are horizontal strips, never a >256px upload. Physical-card pips are
    # a separate transparent layer instead of 160 baked illustration copies.
    target=ASSETS/'textures/font/sanguosha'
    names=list(faces);models={name:i for i,name in enumerate(names)}
    images={};files={}
    for name,im in faces.items():
        index=models[name]
        if im.size==(256,368):
            files[index]='card:item/sanguosha/'+name+'.png';images[index]=im
        else:
            # The small health meter has a different aspect ratio. Preserve
            # its existing card-shaped window appearance; its model is intact.
            images[index]=im.resize((256,368),LANCZOS)
            files[index]='card:font/sanguosha/shared/'+name+'.png'
            save_png(target/'shared'/(name+'.png'),images[index])
    overlays={}
    for i,name in enumerate(sorted(pip_images)):
        im=pip_images[name]
        tile=Image.new('RGBA',(256,368))
        tile.alpha_composite(ImageOps.contain(im,(34,61),LANCZOS),(9,9))
        save_png(target/'pips'/(name+'.png'),tile)
        overlays[name]=(i,tile,'card:font/sanguosha/pips/'+name+'.png')
    codes={}
    for card in deck():
        key=f'{card["id"]:03}'
        models['public/'+key]=models['cards/'+card['key']]
        codes[key]=models['cards/'+card['key']]

    def sliced_font(name,entries,base,spacing_base,slices,step,pip_base,pip_gap,extra_spaces=None):
        providers=[];gaps=dict(extra_spaces or {});fragments={};metrics={}
        h=368//slices;scale=h/9
        def strips(image):
            return [math.floor(((box[2] if (box:=image.crop((0,j*h,256,(j+1)*h)).getchannel('A').getbbox()) else 0))/scale+.5)+1 for j in range(slices)]
        for index in sorted(set(entries)):
            code=index;advances=strips(images[index]);metrics[index]=advances
            providers.append({'type':'bitmap','file':files[index],'height':9,'ascent':8,'chars':[chr(base+code*slices+j) for j in range(slices)]})
            for j,advance in enumerate(advances):
                # A standalone face advances to the next card. Physical cards
                # use a distinct reset before their transparent pip overlay.
                gaps[chr(spacing_base+code*slices+j)]=step-advance
            fragments[index]=[chr(base+code*slices+j)+chr(spacing_base+code*slices+j) for j in range(slices)]
        if pip_base is not None:
            for pi,tile,file in overlays.values():
                providers.append({'type':'bitmap','file':file,'height':9,'ascent':8,'chars':[chr(pip_base+pi*slices+j) for j in range(slices)]})
                for j,advance in enumerate(strips(tile)):gaps[chr(pip_gap+pi*slices+j)]=step-advance
            # Reset slots are separate from ordinary card spacing, so an
            # inspection of a generic face can share its physical-card glyph.
            reset_base=0xC800 if slices==8 else 0xC000
            for index,advances in metrics.items():
                for j,advance in enumerate(advances):gaps[chr(reset_base+index*slices+j)]=-advance
        providers.extend([{'type':'space','advances':gaps},{'type':'reference','id':'minecraft:default_mod'}])
        write_json(ASSETS/f'font/sanguosha/{name}.json',{'providers':providers})
        return fragments,(0xC800 if slices==8 else 0xC000)

    hand,hand_reset=sliced_font('dialog',codes.values(),0xE400,0xF400,8,54,0xD000,0xD400)
    hero,_=sliced_font('hero_dialog',[models['heroes/'+h['key']] for h in HEROES],0xEC00,0xEE00,8,54,None,None)
    # Heroes retain their existing consecutive codepoints, separate from the
    # shared source-file index used by inspection and normal playing cards.
    hero_font=ASSETS/'font/sanguosha/hero_dialog.json'
    obj=json.loads(hero_font.read_text(encoding='utf8'))
    remap={chr(0xEC00+models['heroes/'+h['key']]*8+j):chr(0xEC00+i*8+j) for i,h in enumerate(HEROES) for j in range(8)}
    remap.update({chr(0xEE00+models['heroes/'+h['key']]*8+j):chr(0xEE00+i*8+j) for i,h in enumerate(HEROES) for j in range(8)})
    for provider in obj['providers']:
        if provider['type']=='bitmap':provider['chars']=[''.join(remap.get(c,c) for c in row) for row in provider['chars']]
        elif provider['type']=='space':provider['advances']={remap.get(c,c):v for c,v in provider['advances'].items()}
    write_json(hero_font,obj)
    inspect,inspect_reset=sliced_font('inspect',range(len(names)),0xA000,0xB400,16,110,0xE000,0xF000,{'\ubfff':110})
    hand_fragments={};inspect_fragments={name:inspect[index] for name,index in models.items()}
    for card in deck():
        key=f'{card["id"]:03}';index=codes[key];pi=overlays[SUITS[card['suit']]+'_'+str(card['rank'])][0]
        hand_fragments[key]=[chr(0xE400+index*8+j)+chr(hand_reset+index*8+j)+chr(0xD000+pi*8+j)+chr(0xD400+pi*8+j) for j in range(8)]
        inspect_fragments['public/'+key]=[chr(0xA000+index*16+j)+chr(inspect_reset+index*16+j)+chr(0xE000+pi*16+j)+chr(0xF000+pi*16+j) for j in range(16)]
    write_json(ASSETS/'font/sanguosha/inspect_text.json',{'providers':[
        {'type':'space','advances':{' ':INSPECT_TEXT_ADVANCE,**{chr(INSPECT_PADDING_BASE+n):n*INSPECT_TEXT_ADVANCE for n in range(INSPECT_TEXT_COLUMNS+1)}}},
        {'type':'unihex','hex_file':'minecraft:font/unifont.zip','size_overrides':[{'from':'\0','to':'\uffff','left':0,'right':15}]},
    ]})
    # The card back also uses its model's full-resolution source.
    back_index=models['back']
    back,_=sliced_font('back_dialog',[back_index],0xE100-back_index*8,0xF100-back_index*8,8,54,None,None)
    for obsolete in ('dialog.png','hero_dialog.png','inspect.png','back_dialog.png'):(target/obsolete).unlink(missing_ok=True)
    for old in (target/'windows').glob('*.png'):old.unlink()
    return {'atlas':{'strategy':'shared_item_textures','tiles':len(names),'models':len(models),
                     'pages':[{'texture':file,'indices':[index]} for index,file in files.items()]},
            'dialog':{'base':0xE400,'slices':8,'count':160,'cell':[256,46],'codes':codes,'fragments':hand_fragments},
            'hero_dialog':{'base':0xEC00,'spacing_base':0xEE00,'slices':8,'count':len(HEROES),'cell':[256,46],'step':54},
            'inspection':{'blank':'\ubfff','base':0xA000,'spacing_base':0xB400,'slices':16,'step':110,'cell':[256,23],'models':models,'fragments':inspect_fragments}}


def fonts(faces,pip_images):
    cards=[]
    for card in deck():
        im=faces['cards/'+card['key']].copy()
        pip=ImageOps.contain(pip_images[SUITS[card['suit']]+'_'+str(card['rank'])],(34,61),LANCZOS)
        im.alpha_composite(pip,(9,9));cards.append(im)
    target=ASSETS/'textures/font/sanguosha';target.mkdir(parents=True,exist_ok=True)
    # Overflow hands stay compact thumbnails; their on-screen size is small.
    sheet=Image.new('RGBA',(80*10,112*16))
    for i,im in enumerate(cards):sheet.alpha_composite(im.resize((78,110),LANCZOS),(i%10*80,i//10*112))
    save_png(target/'hand.png',sheet)
    rows=[''.join(chr(0xE000+r*10+c) for c in range(10)) for r in range(16)]
    for height in (40,32,26,22):
        advance={};negative={}
        for i in range(160):
            bbox=sheet.crop((i%10*80,i//10*112,i%10*80+80,i//10*112+112)).getchannel('A').getbbox()
            width=math.floor(bbox[2]*height/112+.5)+1
            step={40:26,32:15,26:11,22:7}[height]
            advance[chr(0xF000+i)]=step-width
            negative[chr(0xE000+i)]=-width/2
            negative[chr(0xF000+i)]=-(step-width)/2
        bitmap_font(f'hand_{height}','card:font/sanguosha/hand.png',rows,height,height-3,advance)
        write_json(ASSETS/f'font/sanguosha/hand_{height}_neg.json',{'providers':[{'type':'space','advances':negative},{'type':'reference','id':'minecraft:default_neg'}]})
    write_json(ROOT/'glyph_manifest.json',{'hand':{'base':0xE000,'count':160,'sizes':[40,32,26,22]},**window_fonts(faces,cards,pip_images)})
    icons={}
    for i,suit in enumerate(SUITS):icons[('♠','♥','♣','♦')[i]]=Image.open(SOURCE/f'image/system/cardsuit/{suit}.png').convert('RGBA')
    for code,key in [(0xEA00,'4'),(0xEA01,'0')]:icons[chr(code)]=Image.open(SOURCE/f'image/fullskin/system/magatamas/{key}.png').convert('RGBA')
    icons[chr(0xEA02)]=Image.open(SOURCE/'image/system/chain.png').convert('RGBA')
    icons[chr(0xEA03)]=faces['cards/lightning'].crop((20,60,236,235))
    icons[chr(0xEA04)]=faces['cards/indulgence'].crop((20,60,236,235))
    icons[chr(0xEA05)]=faces['cards/supply_shortage'].crop((20,60,236,235))
    providers=[];negative={}
    for char,im in icons.items():
        name=f'icon_{ord(char):x}';im=ImageOps.contain(im,(24,24),LANCZOS)
        cell=Image.new('RGBA',(26,26));cell.alpha_composite(im,((26-im.width)//2,(26-im.height)//2));save_png(target/f'{name}.png',cell)
        providers.append({'type':'bitmap','file':f'card:font/sanguosha/{name}.png','height':10,'ascent':8,'chars':[char]})
        bbox=cell.getchannel('A').getbbox();negative[char]=-(math.floor(bbox[2]*10/26+.5)+1)/2
    write_json(ASSETS/'font/sanguosha/hud.json',{'providers':providers+[{'type':'reference','id':'minecraft:default_mod'}]})
    negative[chr(0xEA06)]=-4.5
    write_json(ASSETS/'font/sanguosha/hud_neg.json',{'providers':[{'type':'space','advances':negative},{'type':'reference','id':'minecraft:default_neg'}]})
    return cards


def previews(faces,cards):
    dest=PACK/'docs/releases/rules/images/sanguosha';dest.mkdir(parents=True,exist_ok=True)
    for name,entries in [('cards',[(c['name'],faces['cards/'+c['key']]) for c in CARDS.values()]),('heroes',[(h['name'],faces['heroes/'+h['key']]) for h in DISPLAY_HEROES])]:
        for page in range(0,len(entries),12):
            subset=entries[page:page+12];im=Image.new('RGB',(6*155,math.ceil(len(subset)/6)*242),'#18232c');d=ImageDraw.Draw(im)
            for i,(label,bitmap) in enumerate(subset):
                thumb=bitmap.resize((140,202),LANCZOS);im.paste(thumb,(i%6*155+7,i//6*242),thumb);d.text((i%6*155+77,i//6*242+221),label,font=font(17),anchor='mm',fill='#f7e5bd')
            im.save(dest/f'{name}-{page//12+1:02}.png')
    sample=Image.new('RGB',(8*135,195),'#18232c')
    for i,card in enumerate(cards[:8]):
        bitmap=card.resize((128,184),LANCZOS);sample.paste(bitmap,(i*135,4),bitmap)
    sample.save(dest/'hand-example.png')
    roles=[('主公','lord'),('忠臣','loyalist'),('反贼','rebel'),('内奸','renegade'),('未公开 · 牌背','unknown')]
    sheet=Image.new('RGB',(5*180,276),'#18232c');draw=ImageDraw.Draw(sheet)
    for i,(name,role) in enumerate(roles):
        bitmap=faces['roles/'+role].resize((166,239),LANCZOS)
        sheet.paste(bitmap,(i*180+7,4),bitmap)
        draw.text((i*180+90,259),name,font=font(18),anchor='mm',fill='#f7e5bd')
    sheet.save(dest/'role-cards.png')
    # A resource-derived tabletop preview: exact runtime seat/slot coordinates,
    # with public sample cards. No game screenshot or hidden state is needed.
    from build_sanguosha_visual import SEATS,card_slots,card_scale
    from build_love_letter_visual import turn
    for capacity,positions in SEATS.items():
        extent=3 if capacity==4 else 4
        canvas=Image.open(ASSETS/f'textures/item/sanguosha/board_{capacity}.png').convert('RGBA')
        ratio=canvas.width/extent
        for seat,(x,z,yaw) in enumerate(positions):
            for slot,index,lx,lz in card_slots(capacity):
                if slot in ('judge','last_material'):continue
                label='heroes/'+HEROES[seat]['key'] if slot=='hero' else 'roles/unknown' if slot=='role' else 'health/4_4' if slot=='health' else 'cards/'+{'weapon':'blade','armor':'eight_diagram','offhorse':'chitu','defhorse':'dilu','last':'slash'}[slot]
                face=faces[label]
                scale=card_scale(capacity,slot)
                bitmap=face.resize((round(ratio*scale*10/16),round(ratio*scale)),LANCZOS).rotate(180+yaw,expand=True,resample=Image.Resampling.BICUBIC)
                dx,dz=turn(lx,lz,yaw)
                canvas.alpha_composite(bitmap,(round((x+dx+extent/2)*ratio-bitmap.width/2),round((z+dz+extent/2)*ratio-bitmap.height/2)))
        box=faces['back'].resize((round(ratio*.22),round(ratio*.32)),LANCZOS)
        canvas.alpha_composite(box,((canvas.width-box.width)//2,(canvas.height-box.height)//2))
        # Mild perspective, leaving a compact frame around the table.
        import numpy as np
        source=[(0,0),(canvas.width,0),(canvas.width,canvas.height),(0,canvas.height)]
        target=[(180,55),(1100,55),(1250,825),(30,825)]
        matrix=[];values=[]
        for (sx,sy),(tx,ty) in zip(source,target):
            matrix += [[tx,ty,1,0,0,0,-sx*tx,-sx*ty],[0,0,0,tx,ty,1,-sy*tx,-sy*ty]];values += [sx,sy]
        coefficients=np.linalg.solve(np.array(matrix),np.array(values))
        projected=canvas.transform((1280,880),Image.Transform.PERSPECTIVE,coefficients,Image.Resampling.BICUBIC)
        background=Image.new('RGBA',projected.size,'#172029');background.alpha_composite(projected)
        background.convert('RGB').save(dest/f'board-{capacity}.png')


def game_icon(faces):
    from build_sanguosha_icon import build
    build()


def rules_manifest():
    """Register this generator's previews without replacing existing catalogs."""
    root=PACK/'docs/releases/rules'
    path=root/'images/manifest.json'
    manifest=json.loads(path.read_text(encoding='utf8')) if path.exists() else {'version':1,'images':[],'catalog_counts':{}}
    manifest['images']=[r for r in manifest['images'] if not r['image'].startswith('images/sanguosha/')]
    for image in sorted((root/'images/sanguosha').glob('*.png')):
        manifest['images'].append({'image':image.relative_to(root).as_posix(),
            'source':'tools/build_sanguosha_assets.py','kind':'native-resource-preview',
            'sha256':hashlib.sha256(image.read_bytes()).hexdigest()})
    manifest['catalog_counts'].update(games=24,sanguosha_card_types=len(CARDS),
        sanguosha_physical_cards=len(deck()),sanguosha_heroes=len(HEROES))
    path.write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf8')


def boards():
    """Adapt the original bamboo backdrop; public card slots stay uncluttered."""
    from build_love_letter_visual import SEATS,turn
    background=Image.open(SOURCE/'image/system/backdrop/default.jpg').convert('RGB')
    for capacity in (4,8):
        size=1024 if capacity==4 else 1536
        extent=3 if capacity==4 else 4
        im=ImageOps.fit(background,(size,size),method=LANCZOS).convert('RGBA')
        im=Image.blend(im,Image.new('RGBA',im.size,'#163a36'),.45)
        d=ImageDraw.Draw(im)
        d.rounded_rectangle((8,8,size-9,size-9),radius=40,outline='#d3bc7c',width=7)
        d.rounded_rectangle((22,22,size-23,size-23),radius=32,outline='#8e9a73',width=2)
        d.text((size/2,size/2-105),'三国杀',font=font(64 if capacity==4 else 90,True),fill='#ead7a9',anchor='mm',stroke_width=1)
        d.text((size/2,size/2+105),'SANGUOSHA',font=font(30),fill='#c7c69c',anchor='mm')
        # Layout preview texture names match the actual card areas; the card
        # contents are entities, never baked private information on the cloth.
        save_texture('board_'+str(capacity),im)
        write_json(ROOT/f'board_{capacity}.json',{'extent':extent,'background_source':'upstream/image/system/backdrop/default.jpg','surface_y':1.025})


def audio():
    source_manifest=json.loads((ROOT/'asset_sources.json').read_text(encoding='utf8'))
    overrides=json.loads((ROOT/'audio_overrides.json').read_text(encoding='utf8'))
    rows=[r for r in source_manifest['assets'] if r['path'].startswith('audio/') and r['status']=='verified' and r['path'] not in overrides['excluded']]
    ol=json.loads((ROOT/'ol_audio_sources.json').read_text(encoding='utf8'))
    old_skills={s['key'] for h in HEROES[:25] for s in h['skills']}
    new_skills={s['key'] for h in HEROES[25:] for s in h['skills']}-old_skills
    new_heroes={h['key'] for h in HEROES[25:]}
    def original_voice(row):
        path=Path(row['path'])
        if path.parent.as_posix()=='audio/death':return path.stem not in new_heroes
        if path.parent.as_posix()=='audio/skill':return re.sub(r'\d+$','',path.stem) not in new_skills
        return True
    rows=[r for r in rows if original_voice(r)]
    rows += [dict(path=r['path'],destination=r['destination'],ol=True,sha256=r['sha256']) for r in ol['assets']]
    for row in rows:
        if row['path'] in overrides['replacements']:
            expected=overrides['replacements'][row['path']]['sha256']
            assert hashlib.sha256((SOURCE/row['path']).read_bytes()).hexdigest()==expected,row['path']
    sounds_path=ASSETS/'sounds.json';sounds=json.loads(sounds_path.read_text(encoding='utf8'))
    sounds={key:value for key,value in sounds.items() if not key.startswith('sanguosha.')}
    for path in overrides['excluded']:
        relative=Path(path).relative_to('audio')
        (SOURCE/path).unlink(missing_ok=True)
        (ASSETS/'sounds/sanguosha'/relative).unlink(missing_ok=True)
        (ROOT/'audio_build'/relative.with_suffix('.build.json')).unlink(missing_ok=True)
    report=[]
    def convert(record):
        src=(ROOT if record.get('ol') else SOURCE)/record['path']
        if record.get('ol'):assert hashlib.sha256(src.read_bytes()).hexdigest()==record['sha256']
        relative=Path(record['destination'] if record.get('ol') else Path(record['path']).relative_to('audio').as_posix().lower());dest=ASSETS/'sounds/sanguosha'/relative
        dest.parent.mkdir(parents=True,exist_ok=True)
        music=relative.as_posix()=='system/background.ogg'
        # Mild Magical Athlete music measures -21.04 LUFS and plays at 0.16.
        # Keep this music about 0.5 LU quieter at the same playback volume.
        filter_arg='aformat=channel_layouts=mono,loudnorm=I=-21.5:TP=-2:LRA=9' if music else 'loudnorm=I=-18:TP=-1.5:LRA=7'
        stamp=ROOT/'audio_build'/relative.with_suffix('.build.json');signature=hashlib.sha256(src.read_bytes()+filter_arg.encode()).hexdigest()
        if not dest.exists() or not stamp.exists() or json.loads(stamp.read_text())['signature']!=signature:
            encoding_filter=filter_arg
            if music:
                measured=subprocess.run(['ffmpeg','-nostdin','-hide_banner','-nostats','-i',str(src),'-af',filter_arg+':print_format=json','-f','null','-'],capture_output=True,text=True,check=True)
                levels=json.loads(re.search(r'\{\s*"input_i"[\s\S]*?\}',measured.stderr)[0])
                encoding_filter+=(f':measured_I={levels["input_i"]}:measured_TP={levels["input_tp"]}'
                                  f':measured_LRA={levels["input_lra"]}:measured_thresh={levels["input_thresh"]}'
                                  f':offset={levels["target_offset"]}:linear=true')
            subprocess.run(['ffmpeg','-nostdin','-hide_banner','-loglevel','error','-y','-i',str(src),'-ac','1','-ar','44100','-af',encoding_filter,'-c:a','libvorbis','-q:a','4','-map_metadata','-1',str(dest)],check=True)
            write_json(stamp,{'signature':signature})
        duration=float(subprocess.check_output(['ffprobe','-v','error','-show_entries','format=duration','-of','default=noprint_wrappers=1:nokey=1',str(dest)],text=True))
        return {'key':'sanguosha.'+relative.with_suffix('').as_posix().replace('/','.'),'file':'sanguosha/'+relative.with_suffix('').as_posix(),'ticks':math.ceil(duration*20),'music':music}
    with ThreadPoolExecutor(max_workers=4) as pool:
        for row in pool.map(convert,rows):
            sounds[row['key']]={'sounds':[{'name':'card:'+row['file'],'stream':row['music']}]}
            report.append(row)
    write_json(sounds_path,sounds)
    write_json(ROOT/'audio_manifest.json',report)
    # Remove only superseded new-general voices, never the original 25 voices.
    used={r['file']+'.ogg' for r in report}
    for path in (ASSETS/'sounds/sanguosha').rglob('*.ogg'):
        relative=path.relative_to(ASSETS/'sounds').as_posix()
        if relative in used:continue
        if path.parent.name=='death' and path.stem in new_heroes:path.unlink()
        elif path.parent.name=='skill' and re.sub(r'\d+$','',path.stem) in new_skills:path.unlink()


def build():
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--skip-audio',action='store_true');parser.add_argument('--hero-font-only',action='store_true');args=parser.parse_args()
    if args.hero_font_only:
        # Kept for existing maintenance commands. Shared window pixels mean
        # updating hero glyphs also rebuilds the other font mappings, not art.
        manifest=json.loads((ROOT/'glyph_manifest.json').read_text(encoding='utf8'))
        faces={name:Image.open(ASSETS/f'textures/item/sanguosha/{name}.png').convert('RGBA') for name in manifest['inspection']['models'] if not name.startswith('public/')}
        for role in ('landlord','farmer'):
            name='roles/'+role
            if name not in faces:faces[name]=save_texture(name,landlord_face(role))
        pip_images={p.stem:Image.open(p).convert('RGBA') for p in (ASSETS/'textures/item/sanguosha/pips').glob('*.png')}
        fonts(faces,pip_images)
        print('Rebuilt shared Sanguosha window fonts from existing textures.');return
    faces=artwork();pip_images=pips();boards();models(faces);cards=fonts(faces,pip_images);previews(faces,cards);game_icon(faces);rules_manifest()
    if not args.skip_audio:audio()
    write_json(ROOT/'catalog.json',{'cards':deck(),'heroes':HEROES,'skills':list(SKILLS.values())})
    print(json.dumps({'faces':len(faces),'physical_cards':len(cards),'heroes':len(HEROES)},ensure_ascii=False))


if __name__=='__main__':build()
