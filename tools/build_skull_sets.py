"""Install eight distinct Skull art pairs from saved ImageGen source atlases."""
from i18n import read_text as i18n_read_text
from build_table_pause_guards import write_guarded

from pathlib import Path
import json,shutil
from PIL import Image
P=Path(__file__).resolve().parents[1];R=P.parents[3]/'resourcepacks/fimelcard-rp';F=P/'data/skull/function'
def build():
 entries=json.loads(i18n_read_text(P/'docs/skull-art/sets.json', encoding='utf8'))
 for entry in entries:
  seat=entry['seat'];im=Image.open(P/entry['source']).convert('RGB')
  for index,kind in enumerate(['flower','skull']):
   texture=f'card:item/skull/set{seat}/{kind}';model=f'card:item/skull/set{seat}/{kind}'
   out=R/f'assets/card/textures/item/skull/set{seat}/{kind}.png';out.parent.mkdir(parents=True,exist_ok=True)
   im.crop((round(index*im.width/2),0,round((index+1)*im.width/2),im.height)).resize((256,384),Image.Resampling.LANCZOS).save(out)
   data=json.loads(i18n_read_text(R/f'assets/card/models/item/skull/{kind}.json', encoding='utf8'))
   data['textures']['front']=texture;data['textures']['particle']=texture
   out=R/f'assets/card/models/item/skull/set{seat}/{kind}.json';out.parent.mkdir(parents=True,exist_ok=True);write_guarded(out, json.dumps(data,ensure_ascii=False,indent=2),encoding='utf8')
   data=json.loads(i18n_read_text(R/f'assets/card/items/skull/{kind}.json', encoding='utf8'));data['model']['fallback']['model']=model
   out=R/f'assets/card/items/skull/set{seat}/{kind}.json';out.parent.mkdir(parents=True,exist_ok=True);write_guarded(out, json.dumps(data,ensure_ascii=False,indent=2),encoding='utf8')
 cards=[{'slot':slot,'type':int(slot==4),'model':'card:skull/set$(seat)/'+('skull' if slot==4 else 'flower'),'name':('骷髅牌' if slot==4 else '花牌')+' · 第$(seat)套'} for slot in range(1,5)]
 write_guarded(F/'deck/init_seat.mcfunction', '$data modify entity @s data.skull.seats.s$(seat) set value '+json.dumps({'owned':cards,'hand':[],'stack':[],'visible':[]},ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf8')
 f=F/'challenge/flip.mcfunction';s=i18n_read_text(f, encoding='utf8');s=s.replace('data modify storage skull:io visual.model set value "card:skull/flower"\nexecute if data storage skull:io revealed{type:1} run data modify storage skull:io visual.model set value "card:skull/skull"','data modify storage skull:io visual.model set from storage skull:io revealed.model');write_guarded(f, s,encoding='utf8')
 for name in ['ui/build','ui/discard','rules/show']:
  f=F/(name+'.mcfunction');s=i18n_read_text(f, encoding='utf8').replace('花牌＝万寿菊','花牌＝各自套装的花卉').replace('（万寿菊）','').replace('花牌 · 万寿菊','花牌');write_guarded(f, s,encoding='utf8')
 for folder in ['assets/card/textures/item/skull','assets/card/models/item/skull','assets/card/items/skull']:shutil.copytree(R/folder,R.parent/'Fimel桌游馆'/folder,dirs_exist_ok=True)
 __import__('fix_skull_card_display').build()
if __name__=='__main__':build()
