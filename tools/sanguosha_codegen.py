"""三国杀生成器的公共输出和选择器；所有长期状态按桌持久保存。"""
from pathlib import Path
import json
import re

PACK=Path(__file__).resolve().parents[1]
ROOT=PACK/'data/sanguosha'
RP=PACK.parents[3]/'resourcepacks/fimelcard-rp'
C='@e[type=minecraft:marker,tag=sgs.current,limit=1]'
B='@e[type=minecraft:marker,tag=sgs.board]'
A='@e[type=minecraft:marker,tag=sgs.actor,limit=1]'
T='@e[type=minecraft:marker,tag=sgs.target,limit=1]'
S='@e[type=minecraft:marker,tag=sgs.source,limit=1]'
U='@a[tag=sgs.audience]'
O='@a[tag=sgs.operator,limit=1]'
INSPECT_TEXT_COLUMNS=36
INSPECT_TEXT_ADVANCE=9
INSPECT_PADDING_BASE=0xEF00
# PlainMessage uses FocusableTextWidget, whose maxWidth includes 4px padding
# on each side. Reserve it outside the fixed-width image/text content.
DIALOG_TEXT_PADDING=4
INSPECT_CONTENT_WIDTH=110+INSPECT_TEXT_COLUMNS*INSPECT_TEXT_ADVANCE
INSPECT_PANEL_WIDTH=INSPECT_CONTENT_WIDTH+2*DIALOG_TEXT_PADDING


def js(value):
    return json.dumps(value,ensure_ascii=False,separators=(',',':'))


def description_component(text,color='white',**style):
    """Keep rule terminology hoverable in ordinary text and fixed-width rows."""
    component={'text':text,'color':color,**style}
    if '横置' not in text:return component
    parts=text.split('横置');component['text']='';component['extra']=[]
    for index,part in enumerate(parts):
        if index:component['extra'].append({'text':'横置','hover_event':{'action':'show_text',
            'value':{'text':'目标角色进入连环状态，武将牌横向摆','color':'yellow'}}})
        if part:component['extra'].append({'text':part})
    return component


def put(name,body):
    path=ROOT/'function'/(name+'.mcfunction');path.parent.mkdir(parents=True,exist_ok=True)
    if not isinstance(body,str):body='\n'.join(body)
    body='\n'.join(line[1:] if line.startswith('$') and '$(' not in line else line for line in body.splitlines())
    path.write_text(body.strip()+'\n',encoding='utf8')


def resource(kind,name,body):
    path=ROOT/kind/(name+'.json');path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(json.dumps(body,ensure_ascii=False,indent=2)+'\n',encoding='utf8')


def event(fn,**fields):
    return 'function sanguosha:queue/push '+js({'event':dict(fn='sanguosha:'+fn,**fields)})


def push(fn,**fields):
    line=event(fn,**fields)
    line=re.sub(r'"(\$\([a-zA-Z0-9_]+\))"',r'\1',line)
    return ('$' if '$(' in line else '')+line


def msg(text,color='yellow',target='@s'):
    return f'function sanguosha:feedback/notice '+js({'text':{'text':text,'color':color}}) if target=='@s' else f'tellraw {target} '+js({'text':text,'color':color})


def tell(text,color='gold'):
    return f'tellraw {U} '+js({'text':'[三国杀] '+text,'color':color})


def say_action(verb):
    return f'tellraw {U} '+js([{'text':'[三国杀] ','color':'gold'},{'nbt':'data.sgs.name','entity':A,'interpret':True},{'text':verb,'color':'yellow'}])


FRAME={'fn':'sanguosha:engine/noop','actor':0,'source':0,'target':0,'card':0,'kind':0,'amount':0,'element':'normal','stage':0,'need':1,'skill':'','flags':0,
       'red':0,'suit':0,'rank':0,'ignore_armor':0,'materials':[],'effect':'sanguosha:engine/noop','cursor':0,'checked':0,'cancelled':0,'responded':0,'zone':'hand',
       'accept':'sanguosha:engine/noop','reject':'sanguosha:engine/noop','prompt_kind':'','choices':[],'targets':[],'offered_card':0,'prompt_text':{'text':''},
       'on_cancel':'sanguosha:engine/noop','continuation':'sanguosha:engine/noop','reason':'','jcard':0,'jsuit':-1,'jrank':0,'jred':0,'chain_damage':0,'suspended':0,'attack':0,'effect_actor':0,'unavoidable':0}
OBJECTIVES='''sgs_state sgs_phase sgs_turn sgs_epoch sgs_wait sgs_need sgs_round sgs_dirty sgs_clock sgs_mode sgs_teams sgs_aimmode sgs_music sgs_heromode sgs_count sgs_seq sgs_win sgs_finish
sgs_table sgs_seat sgs_order sgs_alive sgs_hero sgs_role sgs_team sgs_leader sgs_hp sgs_maxhp sgs_chain sgs_face sgs_acted sgs_slash sgs_slashany sgs_drunk sgs_luoyi sgs_skipdraw sgs_skipplay sgs_rende sgs_rendeheal sgs_keji sgs_chosen
sgs_nonce sgs_uiepoch sgs_uitbl sgs_pick sgs_aim sgs_aimttl sgs_hint sgs_panel sgs_prevpanel sgs_notice sgs_musicplay sgs_musicttl sgs_musicat sgs_glow sgs_step sgs_direction sgs_subturn sgs_draftteam sgs_draftleft sgs_setup sgs_counter sgs_selected sgs_wineused sgs_dying sgs_cast sgs_prompt_epoch sgs_uiload sgs_headmode sgs_fxid'''.split()
