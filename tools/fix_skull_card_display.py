from i18n import read_text as i18n_read_text
from i18n import write_text as i18n_write_text, write_bytes as i18n_write_bytes
from pathlib import Path
import json,copy
from PIL import Image,ImageDraw,ImageFont
P=Path(__file__).resolve().parents[1];R=P.parents[3]/'resourcepacks/fimelcard-rp';F=P/'data/skull/function'
def build():
 def write(path,data):path.parent.mkdir(parents=True,exist_ok=True);i18n_write_text(path, json.dumps(data,ensure_ascii=False,indent=2),encoding='utf8',newline='\n')
 edge=R/'assets/card/textures/item/skull/hand_edge.png'
 Image.new('RGB',(1,1),(170,166,151)).save(edge,optimize=True)
 hand_base=json.loads(i18n_read_text(R/'assets/card/models/item/fake_card.json',encoding='utf8'))
 hand_base['textures']={'front':'card:item/skull/back','back':'card:item/skull/back','edge':'card:item/skull/hand_edge','particle':'card:item/skull/hand_edge'}
 for element in hand_base['elements']:
  for face in element['faces'].values():face['texture']='#edge';face['uv']=[0,0,16,16]
 hand_base['elements'][0]['faces']['north']={'texture':'#front','uv':[0,0,16,16]}
 hand_base['elements'][0]['faces']['south']={'texture':'#back','uv':[16,0,0,16]}
 write(R/'assets/card/models/item/skull/hand_base.json',hand_base)
 colors=['#e99b22','#b52c40','#9260cb','#479568','#db579a','#e0bc2d','#e85f48','#5685c5']
 font=ImageFont.truetype('C:/Windows/Fonts/arialbd.ttf',72)
 for seat in range(1,9):
  base=R/f'assets/card/textures/item/skull/set{seat}'
  back=Image.open(R/'assets/card/textures/item/skull/back.png').convert('RGB').resize((256,384))
  d=ImageDraw.Draw(back);d.rectangle((4,4,251,379),outline=colors[seat-1],width=12);d.ellipse((72,136,184,248),fill='#123a3d',outline=colors[seat-1],width=7);d.text((128,192),str(seat),font=font,anchor='mm',fill='#fff4d8');back.save(base/'back.png')
  for kind in ['flower','skull','back']:
   path=f'card:item/skull/set{seat}/{kind}'
   table=json.loads(i18n_read_text(R/'assets/card/models/item/skull/flower.json', encoding='utf8'))
   table['textures']={'front':path,'back':f'card:item/skull/set{seat}/back','particle':path}
   write(R/f'assets/card/models/item/skull/set{seat}/{kind}_table.json',table)
   hand={'parent':'card:item/skull/hand_base','textures':{'front':path,'back':f'card:item/skull/set{seat}/back'}}
   write(R/f'assets/card/models/item/skull/set{seat}/{kind}.json',hand)
   obsolete=base/f'{kind}_hand.png'
   obsolete.unlink(missing_ok=True)
   item={'model':{'type':'minecraft:select','property':'minecraft:display_context','cases':[{'when':['thirdperson_righthand','thirdperson_lefthand'],'model':{'type':'minecraft:model','model':f'card:item/skull/set{seat}/back'}},{'when':'none','model':{'type':'minecraft:model','model':path+'_table'}}],'fallback':{'type':'minecraft:model','model':path}}}
   write(R/f'assets/card/items/skull/set{seat}/{kind}.json',item)
 f=F/'round/play_card.mcfunction';s=i18n_read_text(f, encoding='utf8').replace('model:"card:skull/back"','model:"card:skull/set$(seat)/back"');i18n_write_text(f, s,encoding='utf8')
 # Refresh older already-placed common backs by seat without altering revealed cards.
 f=F/'visual/card.mcfunction';s=i18n_read_text(f, encoding='utf8');line='$execute if data storage skull:visual {model:"card:skull/back"} run data modify storage skull:visual model set value "card:skull/set$(seat)/back"'
 if line not in s:s=s.replace('\n$execute positioned','\n'+line+'\n$execute positioned')
 i18n_write_text(f, s,encoding='utf8')
 from fix_table_card_models import build_skull_models
 build_skull_models()
if __name__=='__main__':build()
