"""Early ordinary generals: queued choices, persistent duels and shared UI.

Run after the base generators. New per-match state lives on the participant
or its queued frame, never in a cross-tick global scratch storage.
"""
from sanguosha_codegen import *
from sanguosha_catalog import HEROES, SKILLS, CARDS
from build_sanguosha_cards import prompt
from build_sanguosha_ui import button

V='@e[type=minecraft:marker,tag=sgs.check_target,limit=1]'
X='@e[type=minecraft:marker,tag=sgs.ext_actor,limit=1]'


def read(name):return (ROOT/'function'/(name+'.mcfunction')).read_text(encoding='utf8')
def edit(name,old,new):
    text=read(name)
    if old not in text:raise AssertionError((name,old))
    put(name,text.replace(old,new))
def before(name,anchor,lines):edit(name,anchor,'\n'.join(lines)+'\n'+anchor)
def after(name,anchor,lines):edit(name,anchor,anchor+'\n'+'\n'.join(lines))
def append(name,lines):put(name,read(name).rstrip()+'\n'+'\n'.join(lines))
def has(entity,key):return f'if data entity {entity} data.sgs.hero.skills[{{key:"{key}"}}]'
def voice(key):return f'function sanguosha:feedback/skill {{key:"{key}"}}'
def fresh(**fields):return 'data modify storage sanguosha:runtime frame set value '+js(dict(FRAME,**fields))
def setfield(field,value):return 'data modify storage sanguosha:runtime frame.'+field+' set value '+js(value)
def q(fn):return [setfield('fn','sanguosha:'+fn),'function sanguosha:queue/copy']
def offer(key,actor='actor',**fields):
    lines=['data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
           'data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"',
           f'data modify storage sanguosha:runtime offered.skill set value "{key}"',
           'data modify storage sanguosha:runtime offered.continuation set value "sanguosha:engine/noop"',
           f'data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.{actor}']
    lines += ['data modify storage sanguosha:runtime offered.'+k+' set value '+js(v) for k,v in fields.items()]
    return lines+[f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered']
def select(key,text):
    return [setfield('skill',key),'function sanguosha:skill/select with storage sanguosha:runtime frame']
def spec(cards=(0,0),targets=(1,1),target='other',equip=0):
    return dict(min_cards=cards[0],max_cards=cards[1],equipment=equip,min_targets=targets[0],max_targets=targets[1],target=target,once=0)
def fail(text):return f'execute as {O} run function sanguosha:feedback/notice '+js({'text':{'text':text,'color':'red'}})


SPECS={
 'qiangxi':spec((0,1),equip=1),
 'tianyi':spec(target='other_hand'), 'quhu':spec(target='other_hand'),
 'luanji':spec((2,2),(0,0),'none'),
 'tianxiang':spec((1,1)), 'leiji':spec(target='any'),
 'jieming':spec(target='any'), 'fangzhu':spec(),
 'yinghun':spec(), 'yinghun_discard':spec((1,1),(0,0),'none',1),
 'yinghun_discard_many':spec((0,160),(0,0),'none',1),
 'shensu_first':spec(), 'shensu_second':spec((1,1),equip=1),
 'tiaoxin':spec(), 'quhu_target':spec(target='any'),
 'huangtian':spec((1,1)), 'zhiba':spec(target='other_hand'),
 'duanliang':spec((1,1),equip=1),
 'lianhuan':spec((1,1),(0,2),'any'),
 'shuangxiong_cast':spec((1,1)),
 'tianyi_attack':spec((0,0),(1,2),'attack'),
 'luanwu_target':spec(),
}
TEXTS={
 'qiangxi':'强袭：选一名攻击范围内的其他角色；不选牌则失去1点体力，或选择一张武器弃置。弃武器后按剩余范围判断。',
 'tianyi':'天义：选择有手牌的其他角色拼点；双方各自选一张手牌，点数大者赢，平局算你没赢。',
 'quhu':'驱虎：选择体力值大于你且有手牌的其他角色拼点。获胜后再选其攻击范围内受伤害的角色。',
 'quhu_target':'驱虎：选择被驱使角色攻击范围内的另一名角色，受到其造成的1点伤害；可以选择你自己。',
 'luanji':'乱击：选择两张相同花色的手牌，当万箭齐发使用，会同时影响队友。',
 'tianxiang':'天香：选一张红桃手牌和一名其他角色，将本次伤害转移给他。你的黑桃手牌受红颜影响视为红桃。',
 'leiji':'雷击：选择一名角色进行判定，黑桃结果令其受到你造成的2点雷电伤害。',
 'jieming':'节命：选择一名存活角色，将其手牌补至体力上限，至多5张。可选择自己。',
 'fangzhu':'放逐：选择一名其他角色，令其摸等于你已损失体力值的牌，然后翻面。',
 'yinghun':'英魂：先选择一名其他角色，随后选择“摸X弃一”或“摸一弃X”。',
 'yinghun_discard':'英魂：选择一张手牌或装备弃置；放弃时由服务端自动补足弃牌。',
 'yinghun_discard_many':'英魂：选择需要弃置的手牌或装备；没有足够的牌时须全部弃置，放弃时自动补足。',
 'shensu_first':'神速①：选择一名其他合法角色，跳过本回合判定与摸牌，视为对其使用一张无距离限制的杀。',
 'shensu_second':'神速②：选择一张手牌或装备区的装备牌和另一名合法角色，弃牌并跳过出牌阶段，视为使用杀。',
 'tiaoxin':'挑衅：选一名攻击范围内包含你的其他角色；其需对你使用杀，否则你弃置其一张手牌或装备。',
 'huangtian':'黄天：选择一张闪或闪电手牌，交给群势力主公张角；本出牌阶段限一次。',
 'zhiba':'制霸：选择吴势力主公孙策拼点。你没赢时，他可获得两张拼点牌；本出牌阶段限一次。',
 'duanliang':'断粮：选择一张黑色基本牌或装备牌，当兵粮寸断使用，选择距离不大于2的其他合法角色。',
 'lianhuan':'连环：选择一张梅花手牌和至多两名角色；不选目标则重铸摸一张。',
 'shuangxiong_cast':'双雄：选择与本回合双雄判定牌颜色不同的一张手牌，以及决斗目标。',
 'tianyi_attack':'天义：为这张杀选择一至两名合法目标。获胜效果使本回合可用两张杀，且杀无距离限制。',
 'luanwu_target':'乱武：选择距离最近且可成为杀目标的另一名角色，随后须对其使用杀，否则失去1点体力。可以放弃并失去体力。',
}


def interfaces():
    raw=read('skill/specifications').split(' set value ',1)[1]
    values=json.loads(raw);values.update(SPECS)
    put('skill/specifications','data modify storage sanguosha:catalog skill_specs set value '+js(values))
    before('skill/select','function sanguosha:prompt/open',[
        f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} run data modify storage sanguosha:runtime prompt.prompt_text set value '+js({'text':text,'color':'aqua'}) for key,text in TEXTS.items()])
    # These skills are granted to other same-faction characters by a lord.
    edit('skill/activate','unless data storage sanguosha:runtime frame{skill:"spear"} unless data storage sanguosha:runtime frame{skill:"halberd"}',
         'unless data storage sanguosha:runtime frame{skill:"spear"} unless data storage sanguosha:runtime frame{skill:"halberd"} unless data storage sanguosha:runtime frame{skill:"huangtian"} unless data storage sanguosha:runtime frame{skill:"zhiba"}')
    anchor='execute if data storage sanguosha:runtime frame{skill:"kurou"} run return run function sanguosha:skill/apply_kurou with storage sanguosha:runtime frame'
    keys=('qiangxi','tianyi','quhu','luanji','duanliang','lianhuan','shuangxiong','huangtian','zhiba','tiaoxin','luanwu')
    before('skill/activate',anchor,[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} run return run function sanguosha:ext/activate with storage sanguosha:runtime frame' for key in keys])
    put('ext/activate',[
        *[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} {has(A,key)} run return run '+fail('此主公技由其他同势力角色在其出牌阶段发起。') for key in ('huangtian','zhiba')],
        f'execute if data storage sanguosha:runtime frame{{skill:"luanwu"}} if data entity {A} data.sgs.ext{{luanwu:1b}} run return run '+fail('乱武每局只能发动一次。'),
        'execute if data storage sanguosha:runtime frame{skill:"luanwu"} run return run function sanguosha:skill/luanwu',
        f'execute if data storage sanguosha:runtime frame{{skill:"shuangxiong"}} unless data entity {A} data.sgs.ext.shuangxiong run return run '+fail('本回合尚未发动双雄并完成判定。'),
        'execute if data storage sanguosha:runtime frame{skill:"shuangxiong"} run data modify storage sanguosha:runtime frame.skill set value "shuangxiong_cast"',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    for key in ('tianxiang','leiji','jieming','fangzhu','yinghun','shensu_first','shensu_second'):
        put('skill/'+key,['function sanguosha:skill/select with storage sanguosha:runtime frame'])
    # Passive-granted skills remain visible and use the same nonce whitelist.
    append('ui/skills',[
        f'execute if score {C} sgs_mode matches 0 if data entity {A} data.sgs.kingdom{{key:"qun"}} unless score {A} sgs_role matches 1 if entity {B}[scores={{sgs_role=1,sgs_hero=35,sgs_alive=1}}] run function sanguosha:ui/skill_text_huangtian',
        f'execute if score {C} sgs_mode matches 0 if data entity {A} data.sgs.kingdom{{key:"wu"}} unless score {A} sgs_role matches 1 if entity {B}[scores={{sgs_role=1,sgs_hero=44,sgs_alive=1}}] run function sanguosha:ui/skill_text_zhiba',
    ])
    # Avoid concatenating a second selector argument list to B.
    edit('ui/skills',B+'[scores=',B[:-1]+',scores=')
    for key in ('huangtian','zhiba'):
        put('ui/granted_component_'+key,read('ui/skill_component_'+key))
        readonly={'type':'minecraft:plain_message','width':470,'contents':{'text':'【'+SKILLS[key]['name']+'】','color':'light_purple','extra':[{'text':' '+SKILLS[key]['description'],'color':'white'}]}}
        put('ui/skill_component_'+key,[
            f'execute {has(A,key)} run return run function sanguosha:ext/lord_readonly_{key}',
            f'function sanguosha:ui/granted_component_{key} with storage sanguosha:ui skill_command',
        ])
        put('ext/lord_readonly_'+key,'data modify storage sanguosha:ui dialog.body append value '+js(readonly))
    append('skill/check_card',['function sanguosha:ext/check_card with storage sanguosha:runtime cost'])
    append('skill/target_predicate',['function sanguosha:ext/check_target with storage sanguosha:runtime frame'])
    append('skill/validate',['function sanguosha:ext/check_selection with storage sanguosha:runtime frame'])
    put('ext/check_card',[
        'data remove storage sanguosha:runtime ext_card',
        f'$data modify storage sanguosha:runtime ext_card set from entity {A} data.sgs.hand[{{id:$(id)}}]',
        f'$execute unless data storage sanguosha:runtime cost{{zone:"hand"}} run data modify storage sanguosha:runtime ext_card set from entity {A} data.sgs.equipment.$(zone)',
        'execute if data storage sanguosha:runtime frame{skill:"qiangxi"} unless data storage sanguosha:runtime ext_card{category:"weapon"} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"shensu_second"} if data storage sanguosha:runtime ext_card{category:"basic"} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"shensu_second"} if data storage sanguosha:runtime ext_card{category:"trick"} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"shensu_second"} if data storage sanguosha:runtime ext_card{category:"delayed"} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"tianxiang"} unless data storage sanguosha:runtime ext_card{suit:0} unless data storage sanguosha:runtime ext_card{suit:1} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"lianhuan"} unless data storage sanguosha:runtime ext_card{suit:2} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"duanliang"} if data storage sanguosha:runtime ext_card{red:1} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"duanliang"} if data storage sanguosha:runtime ext_card{category:"trick"} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"duanliang"} if data storage sanguosha:runtime ext_card{category:"delayed"} run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"huangtian"} unless data storage sanguosha:runtime ext_card{key:"jink"} unless data storage sanguosha:runtime ext_card{key:"lightning"} run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute if data storage sanguosha:runtime frame{{skill:"shuangxiong_cast"}} if data entity {A} data.sgs.ext{{shuangxiong:0}} if data storage sanguosha:runtime ext_card{{red:0}} run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute if data storage sanguosha:runtime frame{{skill:"shuangxiong_cast"}} if data entity {A} data.sgs.ext{{shuangxiong:1}} if data storage sanguosha:runtime ext_card{{red:1}} run scoreboard players set #selection_ok sgs_ctx 0',
    ])
    put('ext/check_selection',[
        'execute if data storage sanguosha:runtime frame{skill:"luanji"} run function sanguosha:ext/check_same_suit',
        'execute if data storage sanguosha:runtime frame{skill:"yinghun_discard_many"} run function sanguosha:ext/check_discard_count',
    ])
    put('ext/check_same_suit',[
        'data modify storage sanguosha:runtime suit_compare set value {a:-1,b:-2}',
        f'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime frame.selected[0]',
        'function sanguosha:ext/first_suit with storage sanguosha:runtime cost',
        'data modify storage sanguosha:runtime cost set from storage sanguosha:runtime frame.selected[1]',
        'function sanguosha:ext/second_suit with storage sanguosha:runtime cost',
        'execute store result score #suit_a sgs_ctx run data get storage sanguosha:runtime suit_compare.a',
        'execute store result score #suit_b sgs_ctx run data get storage sanguosha:runtime suit_compare.b',
        'execute unless score #suit_a sgs_ctx = #suit_b sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
    ])
    for field in ('a','b'):
        put('ext/'+('first' if field=='a' else 'second')+'_suit',[
            f'$data modify storage sanguosha:runtime suit_compare.{field} set from entity {A} data.sgs.hand[{{id:$(id)}}].suit',
        ])


def validation():
    put('ext/check_target',[
        f'execute if data storage sanguosha:runtime frame{{skill:"quhu"}} if score {V} sgs_hp <= {A} sgs_hp run scoreboard players set #selection_ok sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{skill:"huangtian"} run function sanguosha:ext/check_lord {key:"huangtian",kingdom:"qun"}',
        'execute if data storage sanguosha:runtime frame{skill:"zhiba"} run function sanguosha:ext/check_lord {key:"zhiba",kingdom:"wu"}',
        'execute if data storage sanguosha:runtime frame{skill:"qiangxi"} run function sanguosha:ext/check_reach',
        'execute if data storage sanguosha:runtime frame{skill:"quhu_target"} run function sanguosha:ext/check_quhu_reach',
        'execute if data storage sanguosha:runtime frame{skill:"tiaoxin"} run function sanguosha:ext/check_reverse_reach',
        'execute if data storage sanguosha:runtime frame{skill:"duanliang"} run function sanguosha:ext/check_grain',
        *[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} if score {V} sgs_hero matches 11 unless data entity {V} data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0' for key in ('shensu_first','shensu_second','shuangxiong_cast')],
        *[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} {has(V,"weimu")} run scoreboard players set #selection_ok sgs_ctx 0' for key in ('duanliang','lianhuan')],
    ])
    put('ext/check_lord',[
        f'execute unless score {C} sgs_mode matches 0 run scoreboard players set #selection_ok sgs_ctx 0',
        f'$execute unless data entity {A} data.sgs.kingdom{{key:"$(kingdom)"}} run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute unless score {V} sgs_role matches 1 run scoreboard players set #selection_ok sgs_ctx 0',
        f'$execute unless data entity {V} data.sgs.hero.skills[{{key:"$(key)"}}] run scoreboard players set #selection_ok sgs_ctx 0',
    ])
    put('ext/check_reach',[
        f'tag {T} remove sgs.target',f'tag {V} add sgs.target',
        'data modify storage sanguosha:runtime ext_zone set from storage sanguosha:runtime frame.zone',
        'execute if data storage sanguosha:runtime frame.selected[0] run data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime frame.selected[0].zone',
        'function sanguosha:rules/distance','function sanguosha:rules/range',
        'execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
        'data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime ext_zone',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('ext/check_quhu_reach',[
        f'tag {A} remove sgs.actor',f'tag {S} add sgs.actor',
        f'tag {T} remove sgs.target',f'tag {V} add sgs.target',
        f'execute if score {A} sgs_seat = {T} sgs_seat run scoreboard players set #selection_ok sgs_ctx 0',
        'function sanguosha:rules/distance','function sanguosha:rules/range',
        'execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('ext/check_reverse_reach',[
        f'tag {A} add sgs.ext_actor',f'tag {A} remove sgs.actor',f'tag {V} add sgs.actor',
        f'tag {T} remove sgs.target',f'tag {X} add sgs.target',
        'function sanguosha:rules/distance','function sanguosha:rules/range',
        'execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
        f'tag {X} remove sgs.ext_actor','function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('ext/check_grain',[
        f'tag {T} remove sgs.target',f'tag {V} add sgs.target',
        'function sanguosha:rules/distance',
        'execute if score #distance sgs_ctx matches 3.. run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute if data entity {T} data.sgs.judges[{{as_key:"supply_shortage"}}] run scoreboard players set #selection_ok sgs_ctx 0',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('ext/check_discard_count',[
        f'execute store result score #available sgs_ctx run data get entity {A} data.sgs.hand',
        *[f'execute if data entity {A} data.sgs.equipment.{slot}.id run scoreboard players add #available sgs_ctx 1' for slot in ('weapon','armor','offhorse','defhorse')],
        'execute store result score #required sgs_ctx run data get storage sanguosha:runtime frame.need',
        'scoreboard players operation #required sgs_ctx < #available sgs_ctx',
        'execute unless score #cost_count sgs_ctx = #required sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
    ])


def active_actions():
    put('skill/apply_qiangxi',[
        'function sanguosha:skill/mark_used {skill:"qiangxi"}',voice('qiangxi'),
        setfield('target',0),'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        setfield('amount',1),setfield('kind',0),setfield('card',0),setfield('materials',[]),
        *q('damage/start'),
        f'execute unless data storage sanguosha:runtime frame.selected[0] run function sanguosha:ext/qiangxi_lose with storage sanguosha:runtime frame',
        'execute if data storage sanguosha:runtime frame.selected[0] run function sanguosha:skill/discard_selected',
    ])
    put('ext/qiangxi_lose',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor',
        *q('health/lose'),
    ])
    for key in ('tianyi','quhu','zhiba'):
        put('skill/apply_'+key,[
            f'function sanguosha:skill/mark_used {{skill:"{key}"}}',
            'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
            'function sanguosha:queue/context with storage sanguosha:runtime frame',
            voice(key),*(['function sanguosha:ext/zhiba_request'] if key=='zhiba' else ['function sanguosha:ext/pindian/start']),
        ])
    for key,kind in (('luanji',12),('duanliang',20),('lianhuan',18),('shuangxiong_cast',7)):
        put('skill/apply_'+key,[
            setfield('kind',kind),setfield('card',0),
            *(['data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime frame.selected[0].id'] if key=='duanliang' else []),
            'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
            setfield('target',0),'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
            'data modify storage sanguosha:runtime frame.materials set from storage sanguosha:runtime frame.selected',
            'data modify storage sanguosha:runtime frame.costs set from storage sanguosha:runtime frame.selected',
            'function sanguosha:ext/convert_face with storage sanguosha:runtime frame.selected[0]',
            'function sanguosha:queue/context with storage sanguosha:runtime frame',
            'function sanguosha:rules/validate with storage sanguosha:runtime frame',
            'execute unless score #legal sgs_ctx matches 1 run return 0',
            'function sanguosha:card/material_cleanup_schedule',
            *q('action/resolve'),
            'function sanguosha:card/commit_materials',
            voice('shuangxiong' if key=='shuangxiong_cast' else key),
            'function sanguosha:feedback/card with storage sanguosha:runtime frame',
            'function sanguosha:hooks/used with storage sanguosha:runtime frame',
        ])
    put('ext/convert_face',[
        f'$data modify storage sanguosha:runtime converted set from entity {A} data.sgs.hand[{{id:$(id)}}]',
        f'$execute unless data storage sanguosha:runtime frame.selected[{{zone:"hand"}}] run data modify storage sanguosha:runtime converted set from entity {A} data.sgs.equipment.$(zone)',
        'data modify storage sanguosha:runtime frame.red set from storage sanguosha:runtime converted.red',
        'data modify storage sanguosha:runtime frame.suit set from storage sanguosha:runtime converted.suit',
        'data modify storage sanguosha:runtime frame.rank set from storage sanguosha:runtime converted.rank',
    ])
    put('skill/apply_tianyi_attack',[
        setfield('skill',''),setfield('spec',{}),
        'data remove storage sanguosha:runtime frame.selected',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:action/commit with storage sanguosha:runtime frame',
    ])
    # Reverse-direction forced Slash reuses the ordinary response flow.
    put('skill/apply_tiaoxin',[
        'function sanguosha:skill/mark_used {skill:"tiaoxin"}',voice('tiaoxin'),
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.targets[0]',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
        setfield('kind',1),setfield('card',0),setfield('materials',[]),setfield('amount',1),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('collateral_slash','挑衅：对姜维使用杀，否则由姜维弃置你的一张手牌或装备。','engine/noop','ext/tiaoxin_declined',actor='$(actor)'),
    ])
    put('ext/tiaoxin_declined',[
        'data modify storage sanguosha:runtime swap set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime swap',
        setfield('kind',8),setfield('flags',1),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('zone','挑衅：弃置对方的一张手牌或装备。','response/zone','engine/noop',actor='$(actor)'),
    ])


def pindian():
    put('ext/pindian/start',[
        f'execute unless data entity {A} data.sgs.hand[0] run return 0',
        f'execute unless data entity {T} data.sgs.hand[0] run return 0',
        'data modify storage sanguosha:runtime frame.pindian_actor set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.pindian_target set from storage sanguosha:runtime frame.target',
        setfield('stage',0),setfield('stake_a',{'id':0,'rank':0}),setfield('stake_b',{'id':0,'rank':0}),
        'function sanguosha:ext/pindian/ask',
    ])
    put('ext/pindian/ask',[
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('pindian','拼点：双方各选择一张手牌，全部选好后同时公开。点数较大者赢，平局算发起者没赢。','engine/noop','ext/pindian/auto',actor='$(actor)'),
    ])
    put('ui/prompt_pindian',[
        'function sanguosha:ui/hand',button('由服务端选择一张手牌',13,'white'),
    ])
    append('response/eligibility',[
        'execute if data storage sanguosha:runtime frame{prompt_kind:"pindian"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1',
    ])
    anchor='execute if data storage sanguosha:runtime frame{prompt_kind:"fire_show"} run return run function sanguosha:fire/shown_card with storage sanguosha:runtime response'
    before('response/card',anchor,[
        'execute if data storage sanguosha:runtime frame{prompt_kind:"pindian"} run return run function sanguosha:ext/pindian/card with storage sanguosha:runtime response',
    ])
    put('ext/pindian/auto',[
        f'execute unless data entity {A} data.sgs.hand[0] run return run function sanguosha:ext/pindian/abandon',
        f'data modify storage sanguosha:runtime response set from entity {A} data.sgs.hand[0]',
        'data modify storage sanguosha:runtime response.zone set value "hand"',
        'function sanguosha:ext/pindian/card with storage sanguosha:runtime response',
    ])
    put('ext/pindian/card',[
        f'$execute unless data entity {A} data.sgs.hand[{{id:$(id)}}] run return 0',
        'function sanguosha:prompt/close',
        'execute if data storage sanguosha:runtime frame{stage:0} run data modify storage sanguosha:runtime frame.stake_a set from storage sanguosha:runtime response',
        'execute if data storage sanguosha:runtime frame{stage:1} run data modify storage sanguosha:runtime frame.stake_b set from storage sanguosha:runtime response',
        f'$execute as {A} run function sanguosha:card/commit {{id:$(id)}}',
        'execute if data storage sanguosha:runtime frame{stage:1} run return run function sanguosha:ext/pindian/finish',
        setfield('stage',1),
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.pindian_target',
        'function sanguosha:ext/pindian/ask',
    ])
    put('ext/pindian/abandon',[
        setfield('costs',[]),
        'data modify storage sanguosha:runtime frame.costs append from storage sanguosha:runtime frame.stake_a',
        'data modify storage sanguosha:runtime frame.costs append from storage sanguosha:runtime frame.stake_b',
        'function sanguosha:card/material_cleanup_schedule',
    ])
    put('ext/pindian/finish',[
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.pindian_actor',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.pindian_actor',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.pindian_target',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'execute store result score #pd_a sgs_ctx run data get storage sanguosha:runtime frame.stake_a.rank',
        'execute store result score #pd_b sgs_ctx run data get storage sanguosha:runtime frame.stake_b.rank',
        setfield('pindian_won',0),
        'execute if score #pd_a sgs_ctx > #pd_b sgs_ctx run data modify storage sanguosha:runtime frame.pindian_won set value 1',
        'function sanguosha:feedback/chat_card with storage sanguosha:runtime frame.stake_a',
        'data modify storage sanguosha:runtime pd_a_text set from storage sanguosha:runtime chat_card',
        'function sanguosha:feedback/chat_card with storage sanguosha:runtime frame.stake_b',
        f'tellraw {U} [{{text:"[三国杀] 拼点：",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" ",color:"white"}},{{nbt:"pd_a_text",storage:"sanguosha:runtime",interpret:true}},{{text:" 对 ",color:"white"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" ",color:"white"}},{{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}}]',
        'function sanguosha:ext/pindian/abandon',
        *[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} run function sanguosha:ext/pindian/{key}' for key in ('tianyi','quhu','lieren','zhiba')],
        'function sanguosha:system/bump',
    ])
    put('ext/pindian/tianyi',[
        f'execute if data storage sanguosha:runtime frame{{pindian_won:1}} run data modify entity {A} data.sgs.ext.tianyi set value 1b',
        f'execute unless data storage sanguosha:runtime frame{{pindian_won:1}} run data modify entity {A} data.sgs.ext.tianyi set value -1b',
    ])
    put('ext/pindian/quhu',[
        'execute if data storage sanguosha:runtime frame{pindian_won:1} run return run function sanguosha:ext/quhu_won',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor',
        setfield('amount',1),setfield('card',0),setfield('materials',[]),setfield('kind',0),setfield('element','normal'),
        *q('damage/start'),
    ])
    put('ext/quhu_won',[
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.target',
        *select('quhu_target',TEXTS['quhu_target']),
    ])
    put('skill/apply_quhu_target',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        setfield('amount',1),setfield('card',0),setfield('materials',[]),setfield('kind',0),setfield('element','normal'),
        *q('damage/start'),
    ])
    put('ext/pindian/lieren',[
        'execute unless data storage sanguosha:runtime frame{pindian_won:1} run return 0',
        setfield('kind',9),setfield('flags',1),
        *prompt('zone','烈刃：获得对方一张手牌或装备。','response/zone','engine/noop',actor='$(actor)'),
    ])
    put('ext/zhiba_request',[
        f'execute unless data entity {T} data.sgs.ext{{hunzi:1b}} run return run function sanguosha:ext/pindian/start',
        'data modify storage sanguosha:runtime frame.challenger set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('optional','制霸：你已经魂姿觉醒，是否接受这次拼点？','ext/zhiba_accepted','engine/noop',actor='$(actor)'),
    ])
    put('ext/zhiba_accepted',[
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.challenger',
        'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:ext/pindian/start',
    ])
    put('ext/pindian/zhiba',[
        'execute if data storage sanguosha:runtime frame{pindian_won:1} run return 0',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.pindian_target',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('optional','制霸：对方未赢，是否获得两张拼点牌？','ext/zhiba_gain','engine/noop',actor='$(actor)'),
    ])
    put('ext/zhiba_gain',[
        'function sanguosha:ext/gain_processing with storage sanguosha:runtime frame.stake_a',
        'function sanguosha:ext/gain_processing with storage sanguosha:runtime frame.stake_b',
        'function sanguosha:system/bump',
    ])
    put('ext/gain_processing',[
        f'$execute unless data entity {C} data.sgs.processing[{{id:$(id)}}] run return 0',
        f'$data modify entity {A} data.sgs.hand append from entity {C} data.sgs.processing[{{id:$(id)}}]',
        f'$data remove entity {C} data.sgs.processing[{{id:$(id)}}]',
    ])


def turn_skills():
    after('turn/begin',f'data modify entity {A} data.sgs.used set value []',[
        f'data remove entity {A} data.sgs.ext.tianyi',f'data remove entity {A} data.sgs.ext.shuangxiong',
        f'data remove entity {A} data.sgs.ext.skip_judge',
    ])
    edit('hooks/prepare',f'if score {A} sgs_hero matches 11',has(A,'guanxing'))
    append('hooks/prepare',['function sanguosha:ext/prepare with storage sanguosha:runtime frame'])
    put('ext/prepare',[
        f'execute {has(A,"hunzi")} if score {A} sgs_hp matches 1 unless data entity {A} data.sgs.ext{{hunzi:1b}} run function sanguosha:ext/hunzi',
        f'execute {has(A,"yinghun")} if score {A} sgs_hp < {A} sgs_maxhp run function sanguosha:ext/offer_yinghun',
        f'execute {has(A,"shensu")} run function sanguosha:ext/offer_shensu_first',
        f'execute {has(A,"zhiji")} unless data entity {A} data.sgs.hand[0] unless data entity {A} data.sgs.ext{{zhiji:1b}} run function sanguosha:ext/zhiji',
    ])
    put('ext/offer_yinghun',offer('yinghun'))
    put('ext/hunzi',[
        f'data modify entity {A} data.sgs.ext.hunzi set value 1b',
        f'scoreboard players remove {A} sgs_maxhp 1',
        f'scoreboard players operation {A} sgs_hp < {A} sgs_maxhp',
        *[f'data modify entity {A} data.sgs.hero.skills append from storage sanguosha:catalog skills[{{key:"{key}"}}]' for key in ('yingzi','yinghun')],
        voice('hunzi'),'function sanguosha:system/bump',
    ])
    put('ext/zhiji',[
        f'data modify entity {A} data.sgs.ext.zhiji set value 1b',
        f'scoreboard players remove {A} sgs_maxhp 1',
        f'scoreboard players operation {A} sgs_hp < {A} sgs_maxhp',
        f'data modify entity {A} data.sgs.hero.skills append from storage sanguosha:catalog skills[{{key:"guanxing"}}]',
        voice('zhiji'),
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/zhiji_choice"',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
        'function sanguosha:system/bump',
    ])
    put('ext/zhiji_choice',prompt('zhiji','志继觉醒：选择回复1点体力，或摸两张牌。','ext/zhiji_result','ext/zhiji_result',actor='$(actor)'))
    put('ui/prompt_zhiji',[button('回复1点体力',800),button('摸两张牌',801)])
    put('ext/zhiji_result',[
        f'execute if data storage sanguosha:runtime frame{{offered_card:0}} as {A} run function sanguosha:health/heal {{n:1}}',
        f'execute unless data storage sanguosha:runtime frame{{offered_card:0}} as {A} run function sanguosha:deck/draw {{n:2}}',
        *offer('guanxing'),
    ])
    for n in (1,2):
        put('ext/offer_shensu_'+('first' if n==1 else 'second'),[
            'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
            'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/shensu_offer"',
            f'data modify storage sanguosha:runtime offered.stage set value {n}',
            f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
        ])
    put('ext/shensu_offer',[
        setfield('skill','shensu'),
        'execute if data storage sanguosha:runtime frame{stage:1} run return run function sanguosha:ext/shensu_offer_first',
        *prompt('optional','神速②：是否弃一张装备牌并跳过出牌阶段，视为使用一张无距离限制的杀？','skill/shensu_second','ext/normal_play',actor='$(actor)'),
    ])
    put('ext/shensu_offer_first',prompt('optional','神速①：是否跳过本回合判定与摸牌阶段，视为使用一张无距离限制的杀？','skill/shensu_first','engine/noop',actor='$(actor)'))
    for key in ('shensu_first','shensu_second'):
        put('skill/'+key,[setfield('skill',key),'function sanguosha:skill/select with storage sanguosha:runtime frame'])
        put('skill/apply_'+key,[
            voice('shensu'),
            *([f'data modify entity {A} data.sgs.ext.skip_judge set value 1b',f'scoreboard players set {A} sgs_skipdraw 1'] if key=='shensu_first' else
              [*q('turn/discard'),'function sanguosha:skill/discard_selected']),
            'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
            'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
            setfield('kind',1),setfield('card',0),setfield('red',0),setfield('suit',-1),setfield('skill','shensu'),
            setfield('amount',1),setfield('element','normal'),setfield('materials',[]),setfield('targets',[]),
            'function sanguosha:queue/context with storage sanguosha:runtime frame',
            'function sanguosha:feedback/card with storage sanguosha:runtime frame',*q('slash/start'),
        ])
    edit('turn/after_prepare',f'$function sanguosha:queue/push '+js({'event':{'fn':'sanguosha:judge/next','actor':'$(actor)'}}).replace('"$(actor)"','$(actor)'),
         f'$execute unless data entity {A} data.sgs.ext{{skip_judge:1b}} run function sanguosha:queue/push '+js({'event':{'fn':'sanguosha:judge/next','actor':'$(actor)'}}).replace('"$(actor)"','$(actor)'))
    before('turn/play',f'scoreboard players set {C} sgs_phase 4',[
        f'execute {has(A,"shensu")} run return run function sanguosha:ext/offer_play_shensu',
    ])
    put('ext/offer_play_shensu',[
        setfield('stage',2),'function sanguosha:ext/shensu_offer',
    ])
    put('ext/normal_play',[f'scoreboard players set {C} sgs_phase 4','function sanguosha:system/bump'])
    append('skill/cancel',[
        'execute if data storage sanguosha:runtime frame{skill:"shensu_second"} run function sanguosha:ext/normal_play',
        *[f'execute if data storage sanguosha:runtime frame{{skill:"{key}"}} run function sanguosha:ext/discard_auto' for key in ('yinghun_discard','yinghun_discard_many')],
        'execute if data storage sanguosha:runtime frame{skill:"quhu_target"} run function sanguosha:ext/quhu_auto',
    ])
    put('hooks/draw',[
        f'execute {has(A,"shuangxiong")} run return run function sanguosha:ext/draw_choice {{skill:"shuangxiong"}}',
        f'execute {has(A,"zaiqi")} if score {A} sgs_hp < {A} sgs_maxhp run return run function sanguosha:ext/draw_choice {{skill:"zaiqi"}}',
        f'execute if score {A} sgs_hero matches 4 run return run function sanguosha:ext/draw_choice {{skill:"tuxi"}}',
        f'execute if score {A} sgs_hero matches 5 run return run function sanguosha:ext/draw_choice {{skill:"luoyi"}}',
        f'execute {has(A,"yingzi")} run return run function sanguosha:ext/draw_choice {{skill:"yingzi"}}',
        'function sanguosha:turn/draw_normal',
    ])
    put('ext/draw_choice',[
        '$data modify storage sanguosha:runtime frame.skill set value "$(skill)"',
        setfield('continuation','sanguosha:turn/draw_normal'),
        'function sanguosha:skill/offer with storage sanguosha:runtime frame',
    ])
    put('skill/shuangxiong',[
        voice('shuangxiong'),setfield('reason','shuangxiong'),setfield('continuation','sanguosha:ext/shuangxiong_result'),
        'function sanguosha:judge/start with storage sanguosha:runtime frame',
    ])
    put('ext/shuangxiong_result',[
        'execute if data storage sanguosha:runtime frame{jcard:0} run return 0',
        f'data modify entity {A} data.sgs.ext.shuangxiong set from storage sanguosha:runtime frame.jred',
        'function sanguosha:ext/gain_judged with storage sanguosha:runtime frame',
    ])
    put('ext/gain_judged',[
        f'$execute unless data entity {C} data.sgs.discard[{{id:$(jcard)}}] run return 0',
        f'$data modify entity {A} data.sgs.hand append from entity {C} data.sgs.discard[{{id:$(jcard)}}]',
        f'$data remove entity {C} data.sgs.discard[{{id:$(jcard)}}]',
        'function sanguosha:system/bump',
    ])
    put('skill/zaiqi',[
        voice('zaiqi'),
        f'scoreboard players operation #reveal_left sgs_ctx = {A} sgs_maxhp',
        f'scoreboard players operation #reveal_left sgs_ctx -= {A} sgs_hp',
        'function sanguosha:ext/zaiqi_loop',
    ])
    put('ext/zaiqi_loop',[
        'execute if score #reveal_left sgs_ctx matches ..0 run return 0',
        'scoreboard players remove #reveal_left sgs_ctx 1','function sanguosha:deck/refill',
        f'execute unless data entity {C} data.sgs.deck[0] run return 0',
        f'data modify storage sanguosha:runtime reveal set from entity {C} data.sgs.deck[0]',
        f'data remove entity {C} data.sgs.deck[0]',
        'function sanguosha:feedback/chat_card with storage sanguosha:runtime reveal',
        f'tellraw {U} [{{text:"[三国杀] 再起亮出：",color:"gold"}},{{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}}]',
        f'execute if data storage sanguosha:runtime reveal{{suit:1}} as {A} run function sanguosha:health/heal {{n:1}}',
        f'execute if data storage sanguosha:runtime reveal{{suit:1}} run data modify entity {C} data.sgs.discard append from storage sanguosha:runtime reveal',
        f'execute unless data storage sanguosha:runtime reveal{{suit:1}} run data modify entity {A} data.sgs.hand append from storage sanguosha:runtime reveal',
        'function sanguosha:ext/zaiqi_loop','function sanguosha:system/bump',
    ])
    put('skill/apply_yinghun',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        f'scoreboard players operation #lost_hp sgs_ctx = {A} sgs_maxhp',
        f'scoreboard players operation #lost_hp sgs_ctx -= {A} sgs_hp',
        'execute store result storage sanguosha:runtime frame.amount int 1 run scoreboard players get #lost_hp sgs_ctx',
        *prompt('yinghun_mode','英魂：选择让目标摸X弃一，或摸一弃X；X为你已损失的体力值。','ext/yinghun_mode','ext/yinghun_mode',actor='$(actor)'),
        voice('yinghun'),
    ])
    put('ui/prompt_yinghun_mode',[button('摸X张，弃一张',800),button('摸一张，弃X张',801)])
    put('ext/yinghun_mode',[
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        setfield('need',1),
        'execute if data storage sanguosha:runtime frame{offered_card:0} run function sanguosha:skill/draw_amount with storage sanguosha:runtime frame',
        f'execute unless data storage sanguosha:runtime frame{{offered_card:0}} as {A} run function sanguosha:deck/draw {{n:1}}',
        'execute unless data storage sanguosha:runtime frame{offered_card:0} run data modify storage sanguosha:runtime frame.need set from storage sanguosha:runtime frame.amount',
        setfield('skill','yinghun_discard_many'),'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/apply_yinghun_discard_many',['function sanguosha:skill/discard_selected'])
    put('skill/apply_yinghun_discard',['function sanguosha:skill/discard_selected'])
    put('ext/discard_auto',[
        'execute store result score #auto_cost sgs_ctx run data get storage sanguosha:runtime frame.need',
        'function sanguosha:ext/discard_auto_loop',
    ])
    put('ext/discard_auto_loop',[
        'execute if score #auto_cost sgs_ctx matches ..0 run return 0',
        'data remove storage sanguosha:runtime cost',
        f'execute if data entity {A} data.sgs.hand[0] run data modify storage sanguosha:runtime cost set from entity {A} data.sgs.hand[0]',
        'data modify storage sanguosha:runtime cost.zone set value "hand"',
        *[f'execute unless data storage sanguosha:runtime cost.id if data entity {A} data.sgs.equipment.{slot}.id run data modify storage sanguosha:runtime cost set value {{zone:"{slot}"}}\nexecute unless data storage sanguosha:runtime cost.id if data storage sanguosha:runtime cost{{zone:"{slot}"}} run data modify storage sanguosha:runtime cost.id set from entity {A} data.sgs.equipment.{slot}.id' for slot in ('weapon','armor','offhorse','defhorse')],
        'execute unless data storage sanguosha:runtime cost.id run return 0',
        'function sanguosha:skill/discard_one with storage sanguosha:runtime cost',
        'scoreboard players remove #auto_cost sgs_ctx 1','function sanguosha:ext/discard_auto_loop',
    ])


def damage_skills():
    # Every pending damage has its own identity; nested transfers and weapon
    # choices must cancel that damage, not whichever event happens to be first.
    before('damage/start',f'execute unless score {T} sgs_alive matches 1 run return 0',[
        f'scoreboard players add {C} sgs_seq 1',
        f'execute store result storage sanguosha:runtime frame.damage_id int 1 run scoreboard players get {C} sgs_seq',
        'function sanguosha:ext/damage_distance',
    ])
    for token in (f'if score {S} sgs_luoyi matches 1',f'unless data entity {T} data.sgs.hand[0]'):
        edit('damage/start',token,'unless data storage sanguosha:runtime frame{transferred:1b} '+token)
    put('ext/damage_distance',[
        setfield('kuanggu',0),
        f'execute unless {has(S,"kuanggu")[3:]} run return 0',
        f'tag {A} remove sgs.actor',f'tag {S} add sgs.actor',
        'function sanguosha:rules/distance',
        'execute if score #distance sgs_ctx matches ..1 run data modify storage sanguosha:runtime frame.kuanggu set value 1',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    original=read('hooks/before_damage');put('ext/base_before_damage','execute if data storage sanguosha:runtime frame{transferred:1b} run return 0\n'+original)
    put('hooks/before_damage',[
        f'execute {has(T,"tianxiang")} if data entity {T} data.sgs.hand[{{suit:0}}] run function sanguosha:ext/offer_tianxiang',
        f'execute {has(T,"tianxiang")} unless data entity {T} data.sgs.hand[{{suit:0}}] if data entity {T} data.sgs.hand[{{suit:1}}] run function sanguosha:ext/offer_tianxiang',
        'function sanguosha:ext/base_before_damage with storage sanguosha:runtime frame',
    ])
    put('ext/offer_tianxiang',[
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/tianxiang_select"',
        'data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime offered.skill set value "tianxiang"',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('ext/tianxiang_select',[
        f'$execute unless data entity {C} data.sgs.queue[{{fn:"sanguosha:damage/apply",damage_id:$(damage_id)}}] run return 0',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('ext/cancel_damage',[
        f'$data remove entity {C} data.sgs.queue[{{fn:"sanguosha:damage/apply",damage_id:$(damage_id)}}]',
    ])
    # Ice Sword cancels the same indexed event even with Tianxiang queued.
    ice=read('skill/ice_sword').splitlines()
    put('skill/ice_sword',['function sanguosha:ext/cancel_damage with storage sanguosha:runtime frame']+ice[2:])
    put('skill/apply_tianxiang',[
        f'$execute unless data entity {C} data.sgs.queue[{{fn:"sanguosha:damage/apply",damage_id:$(damage_id)}}] run return 0',
        'function sanguosha:ext/cancel_damage with storage sanguosha:runtime frame',
        'function sanguosha:skill/discard_selected',voice('tianxiang'),
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        setfield('targets',[]),setfield('transferred',True),setfield('chain_damage',0),setfield('ignore_armor',0),
        *q('ext/tianxiang_draw'),*q('damage/start'),
    ])
    put('ext/tianxiang_draw',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        f'scoreboard players operation #lost_hp sgs_ctx = {T} sgs_maxhp',
        f'scoreboard players operation #lost_hp sgs_ctx -= {T} sgs_hp',
        'execute if score #lost_hp sgs_ctx matches ..0 run return 0',
        'execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #lost_hp sgs_ctx',
        f'execute as {T} run function sanguosha:deck/draw with storage sanguosha:runtime heal',
    ])
    append('hooks/slash',[
        f'execute {has(S,"liegong")} if score {C} sgs_phase matches 4 if score {S} sgs_seat = {C} sgs_turn run function sanguosha:ext/liegong_offer',
        'function sanguosha:ext/jiang_attack',
    ])
    put('ext/liegong_offer',[
        f'execute store result score #target_hand sgs_ctx run data get entity {T} data.sgs.hand',
        'function sanguosha:rules/range',
        'scoreboard players set #liegong sgs_ctx 0',
        f'execute if score #target_hand sgs_ctx >= {S} sgs_hp run scoreboard players set #liegong sgs_ctx 1',
        'execute if score #target_hand sgs_ctx <= #range sgs_ctx run scoreboard players set #liegong sgs_ctx 1',
        'execute if score #liegong sgs_ctx matches 1 run function sanguosha:ext/liegong_enqueue',
    ])
    put('ext/liegong_enqueue',offer('liegong','source'))
    put('skill/liegong',[
        f'$data modify entity {C} data.sgs.attacks.a$(attack).unavoidable set value 1',voice('liegong'),
    ])
    original=read('hooks/slash_missed');put('ext/base_slash_missed',original)
    put('hooks/slash_missed',[
        'function sanguosha:ext/base_slash_missed with storage sanguosha:runtime frame',
        f'execute {has(S,"mengjin")} if score {T} sgs_alive matches 1 run function sanguosha:ext/offer_mengjin',
    ])
    put('ext/offer_mengjin',offer('mengjin','source'))
    put('skill/mengjin',[
        setfield('kind',8),setfield('flags',1),voice('mengjin'),
        *prompt('zone','猛进：弃置目标的一张手牌或装备。','response/zone','engine/noop',actor='$(actor)'),
    ])
    before('damage/after',f'execute if score {T} sgs_alive matches 1 run function sanguosha:hooks/damaged with storage sanguosha:runtime frame',[
        'function sanguosha:ext/after_damage with storage sanguosha:runtime frame',
    ])
    put('ext/after_damage',[
        f'execute if data storage sanguosha:runtime frame{{kuanggu:1}} if score {S} sgs_alive matches 1 run function sanguosha:ext/offer_kuanggu',
        f'execute {has(S,"lieren")} if score {S} sgs_alive matches 1 if score {T} sgs_alive matches 1 if data storage sanguosha:runtime frame{{chain_damage:0,prompt_kind:"jink"}} if data entity {S} data.sgs.hand[0] if data entity {T} data.sgs.hand[0] run function sanguosha:ext/offer_lieren',
        f'execute {has(T,"jieming")} if score {T} sgs_alive matches 1 run function sanguosha:ext/offer_jieming',
        f'execute {has(T,"fangzhu")} if score {T} sgs_alive matches 1 run function sanguosha:ext/offer_fangzhu',
    ])
    for key,actor in (('lieren','source'),('fangzhu','target')):put('ext/offer_'+key,offer(key,actor))
    put('ext/offer_kuanggu',[
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/kuanggu"',
        'data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.source',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('ext/kuanggu',[f'$execute as {A} run function sanguosha:health/heal {{n:$(amount)}}',voice('kuanggu')])
    put('skill/lieren',[voice('lieren'),'function sanguosha:ext/pindian/start'])
    put('ext/offer_jieming',[
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/jieming_repeat"',
        'data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime offered.need set from storage sanguosha:runtime frame.amount',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('ext/jieming_repeat',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        'execute store result score #jieming_left sgs_ctx run data get storage sanguosha:runtime frame.need',
        'scoreboard players remove #jieming_left sgs_ctx 1',
        'execute store result storage sanguosha:runtime frame.need int 1 run scoreboard players get #jieming_left sgs_ctx',
        'execute if score #jieming_left sgs_ctx matches 1.. run function sanguosha:queue/copy',
        setfield('skill','jieming'),'function sanguosha:skill/select with storage sanguosha:runtime frame',
    ])
    put('skill/apply_jieming',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'scoreboard players operation #fill sgs_ctx = {T} sgs_maxhp',
        'execute if score #fill sgs_ctx matches 6.. run scoreboard players set #fill sgs_ctx 5',
        f'execute store result score #cards sgs_ctx run data get entity {T} data.sgs.hand',
        'scoreboard players operation #fill sgs_ctx -= #cards sgs_ctx',
        'execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #fill sgs_ctx',
        f'execute if score #fill sgs_ctx matches 1.. as {T} run function sanguosha:deck/draw with storage sanguosha:runtime heal',voice('jieming'),
    ])
    put('skill/apply_fangzhu',[
        f'scoreboard players operation #lost_hp sgs_ctx = {A} sgs_maxhp',f'scoreboard players operation #lost_hp sgs_ctx -= {A} sgs_hp',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #lost_hp sgs_ctx',
        f'execute if score #lost_hp sgs_ctx matches 1.. as {T} run function sanguosha:deck/draw with storage sanguosha:runtime heal',
        f'scoreboard players operation {T} sgs_face *= #minus_one sgs_ctx',f'scoreboard players add {T} sgs_face 1',
        voice('fangzhu'),'function sanguosha:ext/face_notice','function sanguosha:system/bump',
    ])
    put('ext/face_notice',[
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:"的武将牌已翻面。",color:"aqua"}}]',
    ])
    put('ext/jiang_attack',[
        'execute unless data storage sanguosha:runtime frame{red:1} run return 0',
        f'execute {has(S,"jiang")} run function sanguosha:ext/offer_jiang_source',
        f'execute {has(T,"jiang")} run function sanguosha:ext/offer_jiang_target',
    ])
    for tag in ('source','target'):put('ext/offer_jiang_'+tag,offer('jiang',tag))
    put('skill/jiang',[f'execute as {A} run function sanguosha:deck/draw {{n:1}}',voice('jiang')])
    append('trick/start',[
        'execute if data storage sanguosha:runtime frame{kind:7} run function sanguosha:ext/jiang_duel',
    ])
    put('ext/jiang_duel',[
        f'execute {has(S,"jiang")} run function sanguosha:ext/offer_jiang_source',
        f'execute {has(T,"jiang")} run function sanguosha:ext/offer_jiang_target',
    ])
    edit('skill/apply_lijian','duel.fn set value "sanguosha:trick/duel"','duel.fn set value "sanguosha:ext/lijian_duel"')
    put('ext/lijian_duel',[*q('trick/duel'),'function sanguosha:ext/jiang_duel'])
    # Niepan interrupts dying before any rescue prompt, and remains spent
    # after reloading or cancelling/reopening the surrounding damage dialog.
    before('dying/check',f'scoreboard players set {T} sgs_dying 1',[
        f'execute {has(T,"niepan")} unless data entity {T} data.sgs.ext{{niepan:1b}} unless data storage sanguosha:runtime frame{{niepan_asked:1b}} run return run function sanguosha:ext/niepan_offer',
    ])
    put('ext/niepan_offer',[
        setfield('niepan_asked',True),
        *prompt('optional','涅槃：每局一次，是否弃置全部牌、解除连环并翻回正面，摸三张牌并回复至3点体力？','skill/niepan','dying/check',actor='$(target)'),
    ])
    put('skill/niepan',[
        f'data modify entity {A} data.sgs.ext.niepan set value 1b',
        f'execute as {A} run function sanguosha:death/discard_all',
        f'scoreboard players set {A} sgs_chain 0',f'scoreboard players set {A} sgs_face 0',
        f'scoreboard players set {A} sgs_hp 3',f'scoreboard players operation {A} sgs_hp < {A} sgs_maxhp',
        f'scoreboard players set {A} sgs_dying 0',f'execute as {A} run function sanguosha:deck/draw {{n:3}}',
        voice('niepan'),'function sanguosha:system/bump',
    ])
    before('death/resolve',f'execute as {T} run function sanguosha:death/discard_all',[
        'function sanguosha:ext/on_death',
    ])
    put('ext/on_death',[
        f'execute as {B} if score @s sgs_alive matches 1 {has("@s","xingshang")} run function sanguosha:ext/xingshang_offer',
    ])
    put('ext/xingshang_offer',[
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"',
        'data modify storage sanguosha:runtime offered.skill set value "xingshang"',
        'data modify storage sanguosha:runtime offered.continuation set value "sanguosha:engine/noop"',
        'execute store result storage sanguosha:runtime offered.actor int 1 run scoreboard players get @s sgs_seat',
        f'data modify storage sanguosha:runtime offered.loot set from entity {T} data.sgs.hand',
        *[f'execute if data entity {T} data.sgs.equipment.{slot}.id run data modify storage sanguosha:runtime offered.loot append from entity {T} data.sgs.equipment.{slot}' for slot in ('weapon','armor','offhorse','defhorse')],
        f'execute if data storage sanguosha:runtime offered.loot[0] run data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('skill/xingshang',[voice('xingshang'),'function sanguosha:ext/xingshang_loop','function sanguosha:system/bump'])
    put('ext/xingshang_loop',[
        'execute unless data storage sanguosha:runtime frame.loot[0] run return 0',
        'data modify storage sanguosha:runtime loot_card set from storage sanguosha:runtime frame.loot[0]',
        'data remove storage sanguosha:runtime frame.loot[0]',
        'function sanguosha:ext/loot_card with storage sanguosha:runtime loot_card',
        'function sanguosha:ext/xingshang_loop',
    ])
    put('ext/loot_card',[
        f'$execute unless data entity {C} data.sgs.discard[{{id:$(id)}}] run return 0',
        f'$data modify entity {A} data.sgs.hand append from entity {C} data.sgs.discard[{{id:$(id)}}]',
        f'$data remove entity {C} data.sgs.discard[{{id:$(id)}}]',
    ])


def judgment_skills():
    # Each modifier is a queued event; opening one prompt must not overwrite
    # another modifier's prompt. Queue reverse order to resolve in turn order.
    old=next(line for line in read('judge/start').splitlines() if 'judge/offer_guicai' in line)
    edit('judge/start',old,'function sanguosha:ext/judge_reactions')
    put('ext/judge_reactions',[
        'scoreboard players set #eight sgs_ctx 8',
        f'scoreboard players operation #judge_order sgs_ctx = {C} sgs_turn',
        f'execute as {B} if score @s sgs_seat = {C} sgs_turn run scoreboard players operation #judge_order sgs_ctx = @s sgs_order',
        'scoreboard players add #judge_order sgs_ctx 7',
        'scoreboard players set #judge_left sgs_ctx 8',
        'function sanguosha:ext/judge_reaction_loop',
    ])
    put('ext/judge_reaction_loop',[
        'execute if score #judge_left sgs_ctx matches ..0 run return 0',
        'scoreboard players operation #judge_slot sgs_ctx = #judge_order sgs_ctx',
        'scoreboard players operation #judge_slot sgs_ctx %= #eight sgs_ctx',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order = #judge_slot sgs_ctx run function sanguosha:ext/judge_enqueue',
        'scoreboard players remove #judge_order sgs_ctx 1','scoreboard players remove #judge_left sgs_ctx 1',
        'function sanguosha:ext/judge_reaction_loop',
    ])
    put('ext/judge_enqueue',[
        f'execute unless {has("@s","guicai")[3:]} unless {has("@s","guidao")[3:]} run return 0',
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/judge_offer"',
        'execute store result storage sanguosha:runtime offered.actor int 1 run scoreboard players get @s sgs_seat',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('ext/judge_offer',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'execute {has(A,"guicai")} if data entity {A} data.sgs.hand[0] run return run function sanguosha:ext/guicai_prompt',
        f'execute {has(A,"guidao")} run function sanguosha:ext/guidao_prompt',
    ])
    for key,text in [('guicai','鬼才：可以用一张手牌替换当前判定牌。'),('guidao','鬼道：可以用一张黑色手牌或装备替换当前判定牌，并获得原判定牌。')]:
        available=[]
        if key=='guidao':available=[f'execute unless data entity {A} data.sgs.hand[{{red:0}}] '+''.join(f'unless data entity {A} data.sgs.equipment.{slot}{{red:0}} ' for slot in ('weapon','armor','offhorse','defhorse'))+'run return 0']
        put('ext/'+key+'_prompt',available+prompt(key,text,'engine/noop','engine/noop',actor='$(actor)'))
    put('ui/prompt_guidao',[
        'function sanguosha:ui/hand','function sanguosha:response/available',
        'data modify storage sanguosha:ui response_equipment set from storage sanguosha:response equipment',
        'function sanguosha:ui/response_equipment',button('放弃',13),
    ])
    # Register before available()'s early return.
    before('response/available','execute unless score #response_known sgs_ctx matches 1 run return 0',[
        f'execute if data storage sanguosha:runtime frame{{prompt_kind:"{key}"}} run scoreboard players set #response_known sgs_ctx 1' for key in ('guidao','pindian')])
    append('response/eligibility',[
        'execute if data storage sanguosha:runtime frame{prompt_kind:"pindian"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"guidao"} if data storage sanguosha:runtime response{red:0} run scoreboard players set #eligible sgs_ctx 1',
    ])
    anchor=next(line for line in read('response/card').splitlines() if 'judge/replace ' in line)
    before('response/card',anchor,[
        'execute if data storage sanguosha:runtime frame{prompt_kind:"guidao"} run return run function sanguosha:ext/guidao_replace with storage sanguosha:runtime response',
    ])
    put('ext/guidao_replace',[
        f'execute unless data entity {C} data.sgs.judgment{{id:0}} run data modify entity {A} data.sgs.hand append from entity {C} data.sgs.judgment',
        f'$data modify entity {C} data.sgs.judgment set from entity {A} data.sgs.hand[{{id:$(id)}}]',
        f'$execute if data storage sanguosha:runtime response{{zone:"hand"}} run data remove entity {A} data.sgs.hand[{{id:$(id)}}]',
        f'$execute unless data storage sanguosha:runtime response{{zone:"hand"}} run data modify entity {C} data.sgs.judgment set from entity {A} data.sgs.equipment.$(zone)',
        f'$execute unless data storage sanguosha:runtime response{{zone:"hand"}} as {A} run function sanguosha:equipment/remove {{slot:"$(zone)",to:1}}',
        f'execute as {A} run function sanguosha:hooks/hand_changed',voice('guidao'),'function sanguosha:prompt/close','function sanguosha:system/bump',
    ])
    after('judge/finish',f'data modify storage sanguosha:runtime result set from entity {C} data.sgs.judgment',[
        f'execute {has(A,"hongyan")} if data storage sanguosha:runtime result{{suit:0}} run data modify storage sanguosha:runtime result merge value {{suit:1,red:1}}',
    ])
    # Keep the physical card unchanged: Hongyan only changes its effective suit.
    after('judge/finish','data modify storage sanguosha:runtime frame set from storage sanguosha:runtime saved_judgment',[
        'function sanguosha:ext/songwei_check',
    ])
    put('ext/songwei_check',[
        f'execute unless score {C} sgs_mode matches 0 run return 0',
        f'execute unless data entity {A} data.sgs.kingdom{{key:"wei"}} run return 0',
        'execute unless data storage sanguosha:runtime frame{jred:0} run return 0',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_role matches 1 {has("@s","songwei")} unless score @s sgs_seat = {A} sgs_seat run function sanguosha:ext/songwei_offer',
    ])
    put('ext/songwei_offer',[
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/songwei_prompt"',
        'execute store result storage sanguosha:runtime offered.lord int 1 run scoreboard players get @s sgs_seat',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('ext/songwei_prompt',prompt('optional','颂威：你的黑色判定牌已生效，是否令主公曹丕摸一张牌？','ext/songwei_gain','engine/noop',actor='$(actor)'))
    put('ext/songwei_gain',[
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.lord',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',voice('songwei'),
        f'execute as {A} run function sanguosha:deck/draw {{n:1}}',
    ])
    # Snapshot before response/count can accept the parent prompt and replace A.
    before('response/card','function sanguosha:response/count with storage sanguosha:runtime frame',[
        'function sanguosha:ext/jink_trigger',
    ])
    after('response/card','function sanguosha:response/discard_cost with storage sanguosha:runtime response',[
        'function sanguosha:ext/prioritize_leiji with storage sanguosha:runtime response',
    ])
    after('combat/parent_answer','function sanguosha:response/count with storage sanguosha:runtime frame',[
        'execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} run function sanguosha:ext/leiji_offer',
    ])
    put('ext/jink_trigger',[
        'execute unless data storage sanguosha:runtime response{effective_kind:2} run return 0',
        f'execute unless {has(A,"leiji")[3:]} run return 0',
        *offer('leiji')[:-1],
        'data modify storage sanguosha:runtime offered.leiji_reply set from storage sanguosha:runtime response.id',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    # response/count may queue the next Jink or Mengjin. Resolve the skill
    # triggered by this Jink first, retaining the actual helper's identity.
    put('ext/prioritize_leiji',[
        f'$execute unless data entity {C} data.sgs.queue[{{skill:"leiji",leiji_reply:$(id)}}] run return 0',
        f'$data modify storage sanguosha:runtime leiji_event set from entity {C} data.sgs.queue[{{skill:"leiji",leiji_reply:$(id)}}]',
        f'$data remove entity {C} data.sgs.queue[{{skill:"leiji",leiji_reply:$(id)}}]',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime leiji_event',
    ])
    put('ext/leiji_offer',[
        f'execute {has(A,"leiji")} run function sanguosha:ext/queue_leiji',
    ])
    put('ext/queue_leiji',offer('leiji'))
    put('skill/apply_leiji',[
        voice('leiji'),'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.targets[0]',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor',
        setfield('reason','leiji'),setfield('continuation','sanguosha:ext/leiji_result'),
        'function sanguosha:queue/context with storage sanguosha:runtime frame','function sanguosha:judge/start',
    ])
    put('ext/leiji_result',[
        'execute unless data storage sanguosha:runtime frame{jsuit:0} run return 0',
        setfield('amount',2),setfield('element','thunder'),setfield('kind',0),setfield('card',0),setfield('materials',[]),
        *q('damage/start'),
    ])
    for key in ('leiji','shuangxiong'):
        append('catalog/load',[f'data modify storage sanguosha:catalog messages.judgments.{key} set from storage sanguosha:catalog messages.skills.{key}'])
        append('feedback/judgment_reason',[f'execute if data storage sanguosha:runtime frame{{reason:"{key}"}} run data modify storage sanguosha:runtime judgment_reason set from storage sanguosha:catalog messages.judgments.{key}'])


def lord_skills():
    put('skill/apply_huangtian',[
        'function sanguosha:skill/mark_used {skill:"huangtian"}',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:skill/give_selected',voice('huangtian'),'function sanguosha:system/bump',
    ])
    edit('turn/discard_check',f'execute if score #hand_count sgs_ctx <= {A} sgs_hp',
         'function sanguosha:ext/hand_limit\nexecute if score #hand_count sgs_ctx <= #hand_limit sgs_ctx')
    put('ext/hand_limit',[
        f'scoreboard players operation #hand_limit sgs_ctx = {A} sgs_hp',
        f'execute if score {C} sgs_mode matches 0 if score {A} sgs_role matches 1 {has(A,"xueyi")} as {B} if score @s sgs_alive matches 1 unless score @s sgs_seat = {A} sgs_seat if data entity @s data.sgs.kingdom{{key:"qun"}} run scoreboard players add #hand_limit sgs_ctx 2',
    ])
    put('ext/wansha',[
        'scoreboard players set #rescue_allowed sgs_ctx 1',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_seat = {C} sgs_turn {has("@s","wansha")} run scoreboard players set #rescue_allowed sgs_ctx 0',
        f'execute if score @s sgs_seat = {C} sgs_turn run scoreboard players set #rescue_allowed sgs_ctx 1',
        'execute if score @s sgs_dying matches 1 run scoreboard players set #rescue_allowed sgs_ctx 1',
    ])
    put('dying/candidate',[
        'function sanguosha:ext/wansha','execute unless score #rescue_allowed sgs_ctx matches 1 run return 0',
    ]+read('dying/candidate').splitlines())
    append('response/can_rescue',[
        f'execute as {A} run function sanguosha:ext/wansha',
        'execute unless score #rescue_allowed sgs_ctx matches 1 run scoreboard players set #eligible sgs_ctx 0',
    ])
    # Luanwu stores each forced actor in its own frame. Recompute the closest
    # distance when their event begins, after all earlier deaths/moves resolve.
    put('skill/luanwu',[
        f'data modify entity {A} data.sgs.ext.luanwu set value 1b',voice('luanwu'),
        f'scoreboard players operation #riot_order sgs_ctx = {A} sgs_order',
        'scoreboard players add #riot_order sgs_ctx 7','scoreboard players set #riot_left sgs_ctx 7',
        'scoreboard players set #eight sgs_ctx 8','function sanguosha:ext/luanwu_enqueue',
    ])
    put('ext/luanwu_enqueue',[
        'execute if score #riot_left sgs_ctx matches ..0 run return 0',
        'scoreboard players operation #riot_slot sgs_ctx = #riot_order sgs_ctx',
        'scoreboard players operation #riot_slot sgs_ctx %= #eight sgs_ctx',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order = #riot_slot sgs_ctx unless score @s sgs_seat = {A} sgs_seat run function sanguosha:ext/luanwu_event',
        'scoreboard players remove #riot_order sgs_ctx 1','scoreboard players remove #riot_left sgs_ctx 1',
        'function sanguosha:ext/luanwu_enqueue',
    ])
    put('ext/luanwu_event',[
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/luanwu_choose"',
        'execute store result storage sanguosha:runtime offered.actor int 1 run scoreboard players get @s sgs_seat',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime offered',
    ])
    put('ext/luanwu_choose',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        *select('luanwu_target',TEXTS['luanwu_target']),
    ])
    append('ext/check_target',[
        'execute if data storage sanguosha:runtime frame{skill:"luanwu_target"} run function sanguosha:ext/check_nearest',
    ])
    put('ext/check_nearest',[
        f'tag {T} remove sgs.target',f'tag {V} add sgs.target',
        'function sanguosha:rules/distance','scoreboard players operation #chosen_distance sgs_ctx = #distance sgs_ctx',
        'function sanguosha:rules/range',
        'execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute if score {V} sgs_hero matches 11 unless data entity {V} data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 unless score @s sgs_seat = {A} sgs_seat run function sanguosha:ext/closer',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('ext/closer',[
        f'tag {T} remove sgs.target','tag @s add sgs.target','function sanguosha:rules/distance',
        'execute if score #distance sgs_ctx < #chosen_distance sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0',
    ])
    put('skill/apply_luanwu_target',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
        setfield('kind',1),setfield('card',0),setfield('materials',[]),setfield('targets',[]),
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        *prompt('collateral_slash','乱武：请对选中的最近角色使用一张杀，否则失去1点体力。','engine/noop','ext/luanwu_lose',actor='$(actor)'),
    ])
    put('ext/luanwu_lose',[
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor',
        setfield('amount',1),*q('health/lose'),
    ])
    put('ext/quhu_auto',[
        'scoreboard players set #quhu_auto sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 run function sanguosha:ext/quhu_candidate',
    ])
    put('ext/quhu_candidate',[
        'execute if score #quhu_auto sgs_ctx matches 1 run return 0',
        f'tag {V} remove sgs.check_target','tag @s add sgs.check_target',
        'scoreboard players set #selection_ok sgs_ctx 1','function sanguosha:ext/check_quhu_reach',
        'execute unless score #selection_ok sgs_ctx matches 1 run return 0',
        'data modify storage sanguosha:runtime frame.targets set value [0]',
        'execute store result storage sanguosha:runtime frame.targets[0] int 1 run scoreboard players get @s sgs_seat',
        'scoreboard players set #quhu_auto sgs_ctx 1','function sanguosha:skill/apply_quhu_target',
    ])
    # Cancellation of a compulsory choice still resolves its consequence.
    append('skill/cancel',[
        'execute if data storage sanguosha:runtime frame{skill:"luanwu_target"} run function sanguosha:ext/luanwu_lose',
    ])


def integration():
    audio=json.loads((RP/'.source/sanguosha/audio_manifest.json').read_text(encoding='utf8'))
    for hero_id,key,voice_key in ((44,'yingzi','sunce_yingzi'),(44,'yinghun','sunce_yinghun'),(42,'guanxing','jiangwei_guanxing')):
        names=[r['key'] for r in audio if r['key'].startswith('sanguosha.skill.'+voice_key)]
        assert names,'Missing OL awakening voice: '+voice_key
        put('audio/skill_'+voice_key,[
            f'execute store result score #voice sgs_ctx run random value 1..{len(names)}',
            *[f'execute if score #voice sgs_ctx matches {i+1} as {U} at @s run playsound card:{name} master @s ~ ~ ~ 0.65' for i,name in enumerate(names)],
        ])
        put('audio/skill_'+key,[f'execute if score {A} sgs_hero matches {hero_id} run return run function sanguosha:audio/skill_{voice_key}']+read('audio/skill_'+key).splitlines())
    append('player/part_init',['data modify entity @s data.sgs.ext set value {}'])
    edit('slash/armor','if predicate {condition:"minecraft:value_check",value:$(red),range:0}',
         'unless data storage sanguosha:runtime frame{skill:"shensu"} if predicate {condition:"minecraft:value_check",value:$(red),range:0}')
    edit('rules/distance',f'execute if score {A} sgs_hero matches 13 run scoreboard players remove #distance sgs_ctx 1',
         '\n'.join(['scoreboard players set #has_mashu sgs_ctx 0',
                    f'execute if score {A} sgs_hero matches 13 run scoreboard players set #has_mashu sgs_ctx 1',
                    f'execute {has(A,"mashu")} run scoreboard players set #has_mashu sgs_ctx 1',
                    'execute if score #has_mashu sgs_ctx matches 1 run scoreboard players remove #distance sgs_ctx 1']))
    # Tianyi changes only Slash usage, not the actual distance used by other
    # skills. The second target still passes the standard target checks.
    path='rules/attack'
    lines=read(path).splitlines()
    lines=[line.replace(f'if score {A} sgs_slash matches 1..',f'if score {A} sgs_slash matches 1.. unless data entity {A} data.sgs.ext{{tianyi:1b}}') for line in lines]
    put(path,[
        f'execute if data entity {A} data.sgs.ext{{tianyi:-1b}} run return run '+fail('天义拼点未赢，本回合不能使用杀。'),
        f'execute if data entity {A} data.sgs.ext{{tianyi:1b}} if score {A} sgs_slash matches 2.. unless score {A} sgs_hero matches 10 unless data entity {A} data.sgs.equipment.weapon{{key:"crossbow"}} run return run function sanguosha:rules/fail '+js({'text':{'text':'天义允许本回合使用两张杀，次数已用完。','color':'red'}}),
    ]+lines)
    edit(path,'execute if score #distance sgs_ctx > #range sgs_ctx',f'execute unless data entity {A} data.sgs.ext{{tianyi:1b}} if score #distance sgs_ctx > #range sgs_ctx')
    # rules/fail, rather than notice, must set #legal=0.
    edit(path,'run return run execute as '+O+' run function sanguosha:feedback/notice','run return run function sanguosha:rules/fail')
    anchor='execute if data storage sanguosha:runtime frame{kind:18} run return run function sanguosha:trick/chain_selection'
    after('input/use_owned',anchor,[
        f'execute if data entity {A} data.sgs.ext{{tianyi:1b}} if data storage sanguosha:runtime frame{{kind:{kind}}} run return run function sanguosha:ext/tianyi_select' for kind in (1,5,6)])
    put('ext/tianyi_select',select('tianyi_attack',TEXTS['tianyi_attack']))
    edit('rules/kind_20',f'unless score {A} sgs_hero matches 14 if score #distance sgs_ctx matches 2..',
         f'unless score {A} sgs_hero matches 14 unless {has(A,"duanliang")[3:]} if score #distance sgs_ctx matches 2..')
    append('rules/kind_20',[
        f'execute {has(A,"duanliang")} if score #distance sgs_ctx matches 3.. run return run function sanguosha:rules/fail '+js({'text':{'text':'断粮只能对距离2以内的角色使用。','color':'red'}}),
    ])
    # Hongyan is an owner-dependent view of a physical card.
    put('ext/hongyan_response',[
        f'execute {has(A,"hongyan")} if data storage sanguosha:runtime response{{suit:0}} run data modify storage sanguosha:runtime response merge value {{suit:1,red:1}}',
    ])
    append('input/read_card',['function sanguosha:ext/hongyan_response'])
    before('input/prepare','data modify storage sanguosha:runtime frame merge from storage sanguosha:runtime response',[
        'function sanguosha:ext/hongyan_response',
    ])
    put('response/eligibility',['function sanguosha:ext/hongyan_response']+read('response/eligibility').splitlines())
    # Fire attack's fast availability check also sees Hongyan's hearts.
    anchor=next(line for line in read('fire/ask_cost').splitlines() if 'run return run function sanguosha:fire/no_cost' in line)
    edit('fire/ask_cost',anchor,anchor.replace('run return run',f'unless {has(S,"hongyan")[3:]} run return run'))
    before('fire/ask_cost','data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',[
        f'$execute {has(S,"hongyan")} unless data entity {S} data.sgs.hand[{{suit:$(suit)}}] unless data storage sanguosha:runtime frame{{suit:1}} run return run function sanguosha:fire/no_cost',
        f'execute {has(S,"hongyan")} if data storage sanguosha:runtime frame{{suit:1}} unless data entity {S} data.sgs.hand[{{suit:0}}] unless data entity {S} data.sgs.hand[{{suit:1}}] run return run function sanguosha:fire/no_cost',
    ])
    # Weimu ignores genuinely black tricks, including delayed and mass tricks;
    # a colourless virtual duel (Lijian) is deliberately not classified black.
    put('ext/black_trick',[
        'scoreboard players set #black_trick sgs_ctx 0',
        'execute if data storage sanguosha:runtime frame{red:0} unless data storage sanguosha:runtime frame{card:0} run scoreboard players set #black_trick sgs_ctx 1',
        'execute if data storage sanguosha:runtime frame{red:0} if data storage sanguosha:runtime frame.materials[0] run scoreboard players set #black_trick sgs_ctx 1',
    ])
    for kind in (7,8,9,15,17,19,20,21):
        append('rules/kind_'+str(kind),[
            'function sanguosha:ext/black_trick',
            f'execute {has(T,"weimu")} if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail '+js({'text':{'text':'帷幕：贾诩不能成为黑色锦囊的目标。','color':'red'}}),
        ])
    put('trick/start',[
        'function sanguosha:ext/black_trick',
        f'execute {has(T,"weimu")} if score #black_trick sgs_ctx matches 1 run return 0',
    ]+read('trick/start').splitlines())
    anchor=next(line for line in read('judge/lightning_scan').splitlines() if 'judge/lightning_move ' in line)
    edit('judge/lightning_scan',anchor,anchor.replace('run function',f'unless {has("@s","weimu")[3:]} run function'))
    # Savage Assault's caster is excluded even when Huoshou changes its damage
    # source. The caster and damage source remain separate frame fields.
    after('trick/mass','data modify storage sanguosha:runtime mass set from storage sanguosha:runtime frame',[
        f'execute if data storage sanguosha:runtime mass{{kind:11}} as {B} if score @s sgs_alive matches 1 {has("@s","huoshou")} store result storage sanguosha:runtime mass.source int 1 run scoreboard players get @s sgs_seat',
    ])
    edit('trick/mass_target','$scoreboard players set #mass_source sgs_ctx $(source)','$scoreboard players set #mass_source sgs_ctx $(actor)')
    put('trick/mass_target',[
        f'execute if data storage sanguosha:runtime mass{{kind:11}} {has("@s","huoshou")} run return 0',
        f'execute if data storage sanguosha:runtime mass{{kind:11}} {has("@s","juxiang")} run return 0',
    ]+read('trick/mass_target').splitlines())
    after('action/commit','function sanguosha:card/commit_from with storage sanguosha:runtime cost',[
        'execute if data storage sanguosha:runtime frame{kind:11} run function sanguosha:ext/mark_savage with storage sanguosha:runtime frame',
    ])
    put('ext/mark_savage',[
        f'$data modify entity {C} data.sgs.processing[{{id:$(card)}}].savage_user set value $(actor)',
    ])
    put('ext/juxiang_cleanup',[
        'scoreboard players set #juxiang_taken sgs_ctx 0',
        f'$execute as {B} if score @s sgs_alive matches 1 {has("@s","juxiang")} unless score @s sgs_seat matches $(savage_user) run function sanguosha:ext/juxiang_take with storage sanguosha:runtime cleanup_card',
    ])
    put('ext/juxiang_take',[
        'execute if score #juxiang_taken sgs_ctx matches 1 run return 0',
        f'$execute unless data entity {C} data.sgs.processing[{{id:$(id)}}] run return 0',
        f'$data modify entity @s data.sgs.hand append from entity {C} data.sgs.processing[{{id:$(id)}}]',
        'data remove entity @s data.sgs.hand[-1].savage_user',
        f'$data remove entity {C} data.sgs.processing[{{id:$(id)}}]',
        'scoreboard players set #juxiang_taken sgs_ctx 1',
        f'tellraw {U} [{{text:"[三国杀] 巨象：",color:"gold"}},{{nbt:"data.sgs.name",entity:"@s",interpret:true}},{{text:" 获得结算结束的南蛮入侵。",color:"yellow"}}]',
        'function sanguosha:system/bump',
    ])
    anchor=read('card/cleanup').splitlines()[0]
    after('card/cleanup',anchor,[
        f'$data modify storage sanguosha:runtime cleanup_card set from entity {C} data.sgs.processing[{{id:$(card)}}]',
        'execute if data storage sanguosha:runtime cleanup_card.savage_user run function sanguosha:ext/juxiang_cleanup with storage sanguosha:runtime cleanup_card',
        f'$execute unless data entity {C} data.sgs.processing[{{id:$(card)}}] run return 0',
    ])


def build():
    interfaces()
    validation()
    active_actions()
    pindian()
    turn_skills()
    damage_skills()
    judgment_skills()
    lord_skills()
    integration()


if __name__=='__main__':build()
