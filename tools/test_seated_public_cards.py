"""真实服务端检查公开牌原座位布局、隐藏牌保密、多桌和重建清理。"""
import json
import shutil
import tempfile
from pathlib import Path
from test_catan_engine import Suite,TABLE as A,OTHER as B,run

PACK=Path(__file__).resolve().parents[1]
def call(game,name,who=A):return [f'execute as {who} at @s run function {game}:{name}']
def putdata(who,path,value):return [f'data modify entity {who} data.{path} set value '+json.dumps(value)]

def build():
    s=Suite()
    def setup(cap=4):
        c=['kill @e[tag=ce.fixture]','kill @e[tag=ab.public_card]','kill @e[tag=it.visual]']
        for who,table in [(A,101),(B,202)]:
            c += [f'execute positioned {8.0 if table==101 else 40.0} 64 8.0 summon minecraft:marker run function catan_engine_test:table {{table:{table}}}',
                  f'scoreboard players set {who} ct_id {table}',f'scoreboard players set {who} ab_id {table}',f'scoreboard players set {who} ct_capacity {cap}']
        return c
    def count(selector,n,name):return ['scoreboard players set #count ce 0',f'execute as {selector} run scoreboard players add #count ce 1']+s.score('#count','ce',n,name)
    def card(n,seat,spell=6,table=101,played=True):
        c=['summon minecraft:marker 8 64 8 '+json.dumps({'Tags':['ce.fixture','test.card'+str(n), 'ab.played' if played else 'ab.hand']})]
        for field,value in [('ab_id',table),('ab_card',n),('ab_owner',seat),('ab_spell',spell)]:c += [f'scoreboard players set @e[tag=test.card{n},limit=1] {field} {value}']
        return c
    def record(n):return ['tag @e[tag=ab.chosen] remove ab.chosen',f'tag @e[tag=test.card{n},limit=1] add ab.chosen']+call('abraca','public/record')
    c=setup()+putdata(A,'abraca.played',[])+card(17,3)+card(18,2,8,played=False)+record(17)
    c+=count('@e[tag=ab.public_card,scores={ab_id=101}]',1,'abraca_success_visible')
    c+=s.check('entity @e[tag=ab.public_card,nbt={data:{public_card:{seat:3,model:"card:abraca/spell_6"}}}]','abraca_correct_owner_and_face')
    c+=record(17)+count('@e[tag=ab.public_card,scores={ab_id=101}]',1,'abraca_no_duplicate_on_refresh')
    c+=count('@e[tag=ab.hand,scores={ab_card=18}]',1,'abraca_private_hand_untouched')
    c+=card(19,1,2)+record(19)+count('@e[tag=ab.public_card,scores={ab_id=101}]',2,'abraca_multiple_casts_accumulate')
    c+=putdata(B,'abraca.played',[{'seat':1,'spell':4,'id':5}])+call('abraca','public/refresh',B)
    c+=count('@e[tag=ab.public_card,scores={ab_id=101}]',2,'abraca_other_table_does_not_clear')
    c+=call('abraca','public/reset',B)+count('@e[tag=ab.public_card,scores={ab_id=202}]',0,'abraca_reset_own_table')+count('@e[tag=ab.public_card,scores={ab_id=101}]',2,'abraca_reset_preserves_other_table')
    s.case('abraca_history',c)
    c=setup()+card(1,2,1)+card(2,4,8)+card(3,1,3,table=202)+card(4,1,7,played=False)+call('abraca','public/refresh')
    c+=count('@e[tag=ab.public_card,scores={ab_id=101}]',2,'abraca_reload_migrates_only_played_own_table')
    c+=record(1)+count('@e[tag=ab.public_card,scores={ab_id=101}]',2,'abraca_migration_does_not_repeat_current_cast')
    s.case('abraca_migration',c)
    c=setup(8)+putdata(A,'abraca.played',[{'seat':8,'spell':i%8+1,'id':i} for i in range(36)])+call('abraca','public/refresh')
    c+=count('@e[tag=ab.public_card,scores={ab_id=101}]',36,'abraca_full_pile_all_visible')
    c+=count('@e[tag=ab.public_card,nbt={data:{public_card:{seat:8}}}]',36,'abraca_full_pile_keeps_seat')
    s.case('abraca_full_pile',c)
    for cap in (4,8):
        for game,prefix in [('abraca','ab'),('ito','it')]:
            c=setup(cap)
            history=[({'seat':seat,'spell':seat%8+1,'id':seat} if game=='abraca' else {'seat':seat,'number':seat*10,'used':2}) for seat in range(1,cap+1)]
            c+=putdata(A,'abraca.played' if game=='abraca' else 'ito.history',history)+call(game,'public/refresh' if game=='abraca' else 'visual/refresh')
            tag='ab.public_card' if game=='abraca' else 'it.visual'
            c+=count('@e[tag='+tag+']',cap,f'{game}_{cap}_each_seat_visible')
            # 直接对照骷髅/斗地主的四边坐标：各座一张，不能挤到桌心。
            expected={4:[(8,7.09),(8.91,8),(8,8.91),(7.09,8)],8:[(7.15,6.62),(8.85,6.62),(9.38,7.15),(9.38,8.85),(8.85,9.38),(7.15,9.38),(6.62,8.85),(6.62,7.15)]}[cap]
            for seat,(x,z) in enumerate(expected,1):
                selector=f'@e[tag={tag},nbt={{data:{{public_card:{{seat:{seat}}}}}}},limit=1]'
                for axis,value in [(0,x),(2,z)]:
                    c += [f'execute store result score #coordinate ce run data get entity {selector} Pos[{axis}] 100']+s.score('#coordinate','ce',f'{round(value*100)-1}..{round(value*100)+1}',f'{game}_{cap}_{seat}_axis{axis}')
            s.case(f'{game}_seats_{cap}',c)
    c=setup()+putdata(A,'ito.history',[{'seat':1,'number':14,'used':2},{'seat':3,'number':3,'used':1},{'seat':1,'number':86,'used':2},{'seat':0,'number':99,'used':2}])+call('ito','visual/refresh')
    c+=count('@e[tag=it.visual]',4,'ito_revealed_and_skipped_and_reference_visible')
    c+=count('@e[tag=it.visual,nbt={data:{public_card:{seat:1}}}]',2,'ito_multiple_cards_same_seat')
    c+=s.check('entity @e[tag=it.visual,nbt={data:{public_card:{seat:3,model:"card:ito/table/3"}}}]','ito_skipped_card_shown_at_original_owner')
    c+=putdata(B,'ito.history',[{'seat':2,'number':62,'used':2}])+call('ito','visual/refresh',B)+count('@e[tag=it.visual,scores={ct_id=101}]',4,'ito_other_table_isolated')
    c+=putdata(A,'ito.history',[])+call('ito','visual/refresh')+count('@e[tag=it.visual,scores={ct_id=101}]',0,'ito_new_round_clears_previous_cards')+count('@e[tag=it.visual,scores={ct_id=202}]',1,'ito_new_round_keeps_other_table')
    s.case('ito_history',c)
    s.finish()
    objectives=['ct_id','ct_capacity','ct_paused','ab_ctx','ab_id','ab_owner','ab_spell','ab_card','it_ctx']
    s.files['bootstrap']='\n'.join(['forceload add 0 0 63 31','scoreboard objectives add ce dummy','scoreboard objectives add ce_id dummy']+[f'scoreboard objectives add {name} dummy' for name in objectives]+[f'schedule function catan_engine_test:case/{next(iter(s.cases))} 5t'])+'\n'
    return s

def prepare(target):
    for game in ('abraca','ito'):
        shutil.copytree(PACK/f'data/{game}',target/f'data/{game}',dirs_exist_ok=True)
    (target/'data/minecraft/tags/function/load.json').write_text('{"values":[]}',encoding='utf8')

if __name__=='__main__':
    tempfile.tempdir=str(PACK.parents[3]/'resourcepacks')
    raise SystemExit(run(build(),prepare_target=prepare,prefix='.seated-cards-',setup_ticks=180))
