"""幂等注册三国杀24；保留原有文本组件与翻译键，三国杀文本跟随客户端语言。"""
import json,re
import i18n
from sanguosha_codegen import PACK,js
from game_picker_ui import load_picker, write_picker, game_number

COMMON=PACK/'data/cardtable/function'


def read(name):return (COMMON/(name+'.mcfunction')).read_text(encoding='utf8')


def write(name,text):
    path=COMMON/(name+'.mcfunction');path.parent.mkdir(parents=True,exist_ok=True)
    path.write_text(text.rstrip()+'\n',encoding='utf8')


def insert(name,line,before=None):
    source=read(name)
    if line in source:return
    if before is None:source=source.rstrip()+'\n'+line
    else:
        assert before in source,(name,before)
        source=source.replace(before,line+'\n'+before,1)
    write(name,source)


def picker(capacity):
    # 使用公共生成器，保留筛选行与六列间距，并同时刷新运行时图标模板。
    meta=load_picker(PACK,capacity)
    actions={game_number(action):action for action in meta['actions']}
    actions[24]={'label':{'text':'三国杀（斗地主3人／团战2、4人）' if capacity==4 else '三国杀（身份5–8人／斗地主3人／团战2、4、6、8人）'},
                 'width':150,'action':{'type':'minecraft:run_command','command':'trigger ct_game_pick set $(p24)'}}
    meta['actions']=[actions[k] for k in sorted(actions)]
    write_picker(PACK,capacity,meta)


def build():
    insert('chairs/settings/minimum','execute if score @s ct_game matches 24 run scoreboard players set #chair_min ct_ctx 2')
    name='chairs/settings/minimum'
    source=read(name).replace('if score @s ct_capacity matches 8 unless score @s sgs_mode matches 1 run scoreboard players set #chair_min ct_ctx 5','if score @s ct_capacity matches 8 if score @s sgs_mode matches 0 run scoreboard players set #chair_min ct_ctx 5')
    write(name,source)
    insert(name,'execute if score @s ct_game matches 24 if score @s ct_capacity matches 8 if score @s sgs_mode matches 0 run scoreboard players set #chair_min ct_ctx 5')
    insert(name,'execute if score @s ct_game matches 24 if score @s sgs_mode matches 2 run scoreboard players set #chair_min ct_ctx 3')
    insert('game/init_selected','execute if score @s ct_game matches 24 run function sanguosha:game/init_table')
    insert('game/start','execute if score @s ct_game matches 24 run function sanguosha:game/start',
           'execute unless score @s ct_start matches 1 run return fail')
    for name,endpoint in (('game/open_settings','settings/open'),('game/open_rules','rules/show')):
        anchor=next(line for line in read(name).splitlines() if 'tellraw' in line and '当前游戏没有提供' in line)
        insert(name,f'execute if score @s ct_game matches 24 run return run function sanguosha:{endpoint}',anchor)
    insert('vote/finish','execute if score @s ct_game matches 24 run return run function sanguosha:game/end_vote')
    insert('menu/render','execute if score @s ct_game matches 24 run function cardtable:menu/game_name_sanguosha',
           'execute unless score @s ct_capacity matches 4')
    write('menu/game_name_sanguosha','summon minecraft:text_display ~ ~3.00 ~ {data:{cardtable:{new_ui:1b}},text:{text:"三国杀",color:"gold",bold:true},billboard:"vertical",alignment:"center",line_width:200,background:0,shadow:1b,see_through:0b,view_range:24f,brightness:{block:15,sky:15}}')
    insert('menu/select_game','execute if score @s ct_game matches 24 run function sanguosha:game/remove',
           'scoreboard players operation @s ct_game = #pick_choice ct_ctx')
    insert('menu/select_game','execute if score @s ct_game matches 24 run tellraw @a[tag=ct.switch_actor,limit=1] {text:"[牌桌] 已选择：三国杀",color:"gold"}',
           'function cardtable:game/init_selected')
    insert('menu/select_game','execute if score @s ct_game matches 24 run function cardtable:log {text:"切换游戏：三国杀"}',
           'function cardtable:game/init_selected')
    for endpoint in ('abort','remove'):
        guard='if score @s ct_state matches 1 ' if endpoint=='abort' else ''
        insert('table/remove',f'execute {guard}if score @s ct_game matches 24 run function sanguosha:game/{endpoint}',
               'execute if score @s ct_skin matches 1..6 unless')
    insert('game/remove_offline_player','execute if entity @s[tag=sgs.player] run function sanguosha:player/clear_state',
           'function cardtable:seat/remove_player')
    for name in ('seat/leave','seat/remove_player'):
        source=read(name);line='execute if score @s sgs_setnonce matches 1.. run function sanguosha:settings/clear_session'
        if line not in source:write(name,line+'\n'+source)
    insert('menu/picker/open','scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx\nscoreboard players add #pick_button ct_ctx 24\nexecute store result storage cardtable:picker p24 int 1 run scoreboard players get #pick_button ct_ctx',
           'execute if score @s ct_capacity matches 8 run return')
    for name in ('menu/render','menu/picker/handle'):
        write(name,re.sub(r'(ct_game matches 1\.\.|#pick_choice ct_ctx matches 1\.\.)(\d+)',
                         lambda m:m[1]+str(max(24,int(m[2]))),read(name)))
    write('load',re.sub(r'(#game_count ct_ctx )(\d+)',lambda m:m[1]+str(max(24,int(m[2]))),read('load')))
    for capacity in (4,8):picker(capacity)
    labels={
        '三国杀（斗地主3人／团战2、4人）':'Sanguosha (Landlord: 3; teams: 2/4)',
        '三国杀（身份5–8人／斗地主3人／团战2、4、6、8人）':'Sanguosha (Identity: 5–8; Landlord: 3; teams: 2/4/6/8)',
    }
    for record in i18n.catalog():
        if record['zh_cn'] in labels:
            record['en_us']=labels[record['zh_cn']];i18n._dirty=True
    i18n.flush()
    for locale in ('zh_cn','en_us'):
        path=i18n.RP/f'assets/card/lang/{locale}.json'
        language=json.loads(path.read_text(encoding='utf8'))
        for record in i18n.catalog():
            if record['zh_cn'] in labels:language[record['key']]=i18n.language_template(record,locale)
        path.write_text(json.dumps(language,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    for kind in ('load','tick'):
        path=PACK/f'data/minecraft/tags/function/{kind}.json';data=json.loads(path.read_text(encoding='utf8'))
        entry='sanguosha:'+kind
        if entry not in data['values']:
            if kind=='load':data['values'].insert(data['values'].index('cardtable:system/loaded'),entry)
            else:data['values'].append(entry)
        path.write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print('Registered Sanguosha 24; preserved existing translated menu entries.')


if __name__=='__main__':build()
