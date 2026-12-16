"""三国杀牌的合法性、原子提交、锦囊无懈链与响应处理。"""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS


def fail(text):
    return 'return run function sanguosha:rules/fail '+js({'text':{'text':text,'color':'red'}})


def prompt(kind,text,accept,reject,actor='$(target)'):
    # Callers often calculate the actor inside the same function. Copy the
    # current frame field instead of turning that function into a macro whose
    # caller would have to supply an obsolete/precalculation actor argument.
    actor_command=('data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.'+actor[2:-1]
                   if actor.startswith('$(') and actor.endswith(')') else
                   'data modify storage sanguosha:runtime prompt.actor set value '+str(actor))
    return [
        'data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',
        actor_command,
        'data modify storage sanguosha:runtime prompt merge value '+js({'prompt_kind':kind,'prompt_text':{'text':text,'color':'yellow'},'accept':'sanguosha:'+accept,'reject':'sanguosha:'+reject}),
        'function sanguosha:prompt/open',
    ]


def build():
    put('rules/fail',[
        'scoreboard players set #legal sgs_ctx 0',
        f'$execute as {O} run function sanguosha:feedback/notice {{text:$(text)}}',
        'return 0',
    ])
    put('rules/validate',[
        'scoreboard players set #legal sgs_ctx 1',
        f'execute unless score {C} sgs_state matches 2 run '+fail('本局尚未开始或已经结束。'),
        f'execute unless score {A} sgs_alive matches 1 run '+fail('你已阵亡，不能继续出牌。'),
        f'execute if score {C} sgs_wait matches 1 run '+fail('请先完成当前的响应或技能选择。'),
        f'execute if data entity {C} data.sgs.queue[0] run '+fail('正在结算上一张牌，请稍候。'),
        f'execute unless score {C} sgs_phase matches 4 run '+fail('现在不是出牌阶段。'),
        f'execute unless score {A} sgs_seat = {C} sgs_turn run '+fail('还没有轮到你的回合。'),
        '$function sanguosha:rules/kind_$(kind) with storage sanguosha:runtime frame',
    ])
    put('rules/other',[
        f'execute unless entity {T} run '+fail('请先瞄准目标玩家或其桌上的武将牌，或使用头颅精准选择。'),
        f'execute unless score {T} sgs_alive matches 1 run '+fail('不能对已阵亡的玩家使用这张牌。'),
        f'execute if score {A} sgs_seat = {T} sgs_seat run '+fail('这张牌不能对自己使用。'),
        'return 1',
    ])
    put('rules/attack',[
        'function sanguosha:rules/other',
        'execute if score #legal sgs_ctx matches 0 run return 0',
        f'execute if score {T} sgs_hero matches 11 unless data entity {T} data.sgs.hand[0] run '+fail('诸葛亮没有手牌，空城使其不能成为杀的目标。'),
        f'execute if score {A} sgs_slash matches 1.. unless score {A} sgs_hero matches 10 unless data entity {A} data.sgs.equipment.weapon{{key:"crossbow"}} run '+fail('本出牌阶段已经使用过杀；需要咆哮或诸葛连弩才能继续使用。'),
        f'execute if score {A} sgs_slash matches 1.. unless score {A} sgs_hero matches 10 if data storage sanguosha:runtime frame{{zone:"weapon"}} run '+fail('将武器转化为杀时，该武器不再提供额外出杀次数。'),
        'function sanguosha:rules/distance','function sanguosha:rules/range',
        'execute if score #distance sgs_ctx > #range sgs_ctx run '+fail('目标不在你的攻击范围内，请考虑武器、两匹马和马术的距离修正。'),
    ])
    put('rules/zone',[
        'function sanguosha:rules/other','execute if score #legal sgs_ctx matches 0 run return 0',
        f'execute unless data entity {T} data.sgs.hand[0] unless data entity {T} data.sgs.equipment.weapon.id unless data entity {T} data.sgs.equipment.armor.id unless data entity {T} data.sgs.equipment.offhorse.id unless data entity {T} data.sgs.equipment.defhorse.id unless data entity {T} data.sgs.judges[0] run '+fail('这名玩家的手牌、装备区和判定区都没有牌。'),
    ])
    for key,card in CARDS.items():
        body=[];kind=card['kind']
        if key in ('slash','fire_slash','thunder_slash'):body=['function sanguosha:rules/attack']
        elif key in ('jink','nullification'):body=[fail('这张牌只能在对应的响应时机使用。')]
        elif key=='peach':body=[f'execute if score {A} sgs_hp >= {A} sgs_maxhp run '+fail('你的体力已满；出牌阶段只能对自己使用桃。')]
        elif key=='analeptic':body=[f'execute if score {A} sgs_wineused matches 1 run '+fail('本出牌阶段已经使用过酒。')]
        elif key in ('snatch','dismantlement'):
            body=['function sanguosha:rules/zone','execute if score #legal sgs_ctx matches 0 run return 0']
            if key=='snatch':body += [f'execute if score {T} sgs_hero matches 21 run '+fail('陆逊的谦逊使其不能成为顺手牵羊的目标。'),'function sanguosha:rules/distance',f'execute unless score {A} sgs_hero matches 14 if score #distance sgs_ctx matches 2.. run '+fail('顺手牵羊只能对距离1以内的角色使用。')]
        elif key=='duel':body=['function sanguosha:rules/other','execute if score #legal sgs_ctx matches 0 run return 0',f'execute if score {T} sgs_hero matches 11 unless data entity {T} data.sgs.hand[0] run '+fail('诸葛亮没有手牌，空城使其不能成为决斗的目标。')]
        elif key=='fire_attack':body=[f'execute unless entity {T} run '+fail('请指定一名有手牌的角色。'),f'execute unless score {T} sgs_alive matches 1 run '+fail('目标已经阵亡。'),f'execute unless data entity {T} data.sgs.hand[0] run '+fail('目标没有手牌，不能使用火攻。')]
        elif key in ('indulgence','supply_shortage'):
            body=['function sanguosha:rules/other','execute if score #legal sgs_ctx matches 0 run return 0',f'execute if data entity {T} data.sgs.judges[{{as_key:"{key}"}}] run '+fail('目标的判定区已经有同名延时锦囊。')]
            if key=='indulgence':body += [f'execute if score {T} sgs_hero matches 21 run '+fail('陆逊的谦逊使其不能成为乐不思蜀的目标。')]
            else:body += ['function sanguosha:rules/distance',f'execute unless score {A} sgs_hero matches 14 if score #distance sgs_ctx matches 2.. run '+fail('兵粮寸断只能对距离1以内的角色使用。')]
        elif key=='lightning':body=[f'execute if data entity {A} data.sgs.judges[{{as_key:"lightning"}}] run '+fail('你的判定区已经有闪电。')]
        elif key=='collateral':body=['function sanguosha:rules/other','execute if score #legal sgs_ctx matches 0 run return 0',f'execute unless data entity {T} data.sgs.equipment.weapon.id run '+fail('借刀杀人的第一目标必须装备武器。')]
        put('rules/kind_'+str(kind),body or ['return 1'])
    put('action/commit',[
        'function sanguosha:rules/validate with storage sanguosha:runtime frame',
        'execute unless score #legal sgs_ctx matches 1 run return 0',
        f'$execute if data storage sanguosha:runtime frame{{zone:"hand"}} unless data entity {A} data.sgs.hand[{{id:$(card)}}] run return 0',
        f'$execute unless data storage sanguosha:runtime frame{{zone:"hand"}} unless data entity {A} data.sgs.equipment.$(zone){{id:$(card)}} run return 0',
        push('card/cleanup',card='$(card)'),
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:action/resolve"',
        'function sanguosha:queue/copy',
        '$data modify storage sanguosha:runtime cost set value {id:$(card),zone:"$(zone)"}',
        'function sanguosha:card/commit_from with storage sanguosha:runtime cost',
        # A manually armed conversion applies to one committed card. Keep it
        # while choosing targets or correcting an invalid play, then disarm.
        f'scoreboard players operation #caster_seat sgs_ctx = {A} sgs_seat',
        f'execute as {U} if score @s sgs_seat = #caster_seat sgs_ctx run scoreboard players set @s sgs_cast 0',
        'function sanguosha:feedback/card with storage sanguosha:runtime frame',
        'function sanguosha:hooks/used with storage sanguosha:runtime frame',
    ])
    put('action/resolve',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        '$function sanguosha:effect/kind_$(kind) with storage sanguosha:runtime frame',
    ])
    for key,card in CARDS.items():
        kind=card['kind']
        if key in ('slash','fire_slash','thunder_slash'):
            body=[f'scoreboard players add {A} sgs_slash 1',f'scoreboard players set {A} sgs_slashany 1',
                  'data modify storage sanguosha:runtime frame.amount set value 1',
                  f'execute if score {A} sgs_drunk matches 1 run data modify storage sanguosha:runtime frame.amount set value 2',
                  f'scoreboard players set {A} sgs_drunk 0',
                  'data modify storage sanguosha:runtime frame.element set value '+js('fire' if key=='fire_slash' else 'thunder' if key=='thunder_slash' else 'normal'),
                  'function sanguosha:slash/enqueue_targets with storage sanguosha:runtime frame']
        elif card['category'] in ('weapon','armor','offhorse','defhorse'):
            body=[f'function sanguosha:equipment/equip {{slot:"{card["category"]}"}}']
        elif card['category']=='delayed':
            body=[]
            if key=='lightning':body += ['$data modify storage sanguosha:runtime frame.target set value $(actor)','function sanguosha:queue/context with storage sanguosha:runtime frame']
            body += [f'data modify storage sanguosha:runtime frame.as_key set value "{key}"','function sanguosha:trick/delayed with storage sanguosha:runtime frame']
        elif card['category']=='trick':
            body=[]
            if card['target']=='self':body+=['$data modify storage sanguosha:runtime frame.target set value $(actor)','function sanguosha:queue/context with storage sanguosha:runtime frame']
            if card['target'] in ('all','all_other'):body=['function sanguosha:trick/mass with storage sanguosha:runtime frame']
            elif key=='iron_chain':body=['function sanguosha:trick/chain_choose with storage sanguosha:runtime frame']
            else:body += [f'data modify storage sanguosha:runtime frame.effect set value "sanguosha:trick/{key}"','function sanguosha:trick/start with storage sanguosha:runtime frame']
        elif key=='peach':body=[f'execute as {A} run function sanguosha:health/heal {{n:1}}']
        elif key=='analeptic':body=[f'scoreboard players set {A} sgs_drunk 1',f'scoreboard players set {A} sgs_wineused 1','function sanguosha:system/dirty']
        else:body=['return 0']
        put('effect/kind_'+str(kind),body)
    put('equipment/equip',[
        f'$execute if data entity {A} data.sgs.equipment.$(slot).id as {A} run function sanguosha:equipment/remove {{slot:"$(slot)",to:0}}',
        f'$data modify entity {A} data.sgs.equipment.$(slot) set from entity {C} data.sgs.processing[{{id:$(card)}}]',
        f'$data remove entity {C} data.sgs.processing[{{id:$(card)}}]',
        'function sanguosha:system/bump',
    ])
    # equip() is invoked from a frame; merge its slot without losing card ID.
    put('equipment/equip',[f'$data modify storage sanguosha:runtime frame.slot set value "$(slot)"',
                           'function sanguosha:equipment/apply with storage sanguosha:runtime frame'])
    put('equipment/apply',[
        f'$execute if data entity {A} data.sgs.equipment.$(slot).id as {A} run function sanguosha:equipment/remove {{slot:"$(slot)",to:0}}',
        f'$data modify entity {A} data.sgs.equipment.$(slot) set from entity {C} data.sgs.processing[{{id:$(card)}}]',
        f'$data remove entity {C} data.sgs.processing[{{id:$(card)}}]',
        'function sanguosha:system/bump',
    ])
    put('equipment/remove',[
        '$execute unless data entity @s data.sgs.equipment.$(slot).id run return 0',
        'data modify storage sanguosha:runtime lost set value {key:""}',
        '$data modify storage sanguosha:runtime lost set from entity @s data.sgs.equipment.$(slot)',
        f'$execute if predicate {{condition:"minecraft:value_check",value:$(to),range:0}} run data modify entity {C} data.sgs.discard append from entity @s data.sgs.equipment.$(slot)',
        '$data remove entity @s data.sgs.equipment.$(slot)',
        'function sanguosha:hooks/equipment_lost',
        'function sanguosha:system/dirty',
    ])
    put('trick/start',[
        'data modify storage sanguosha:runtime frame.effect_actor set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:trick/seek"',
        f'execute store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get {A} sgs_order',
        'data modify storage sanguosha:runtime frame.checked set value 0',
        'data modify storage sanguosha:runtime frame.cancelled set value 0',
        'function sanguosha:queue/copy',
    ])
    put('trick/seek',[
        f'$execute if predicate {{condition:"minecraft:value_check",value:$(checked),range:{{min:0}}}} if score {C} sgs_state matches 2 run function sanguosha:trick/count with storage sanguosha:runtime frame',
    ])
    put('trick/count',[
        'scoreboard players set #checked sgs_ctx 0',
        '$scoreboard players set #checked sgs_ctx $(checked)',
        f'execute if score #checked sgs_ctx >= {C} sgs_count run return run function sanguosha:trick/settle with storage sanguosha:runtime frame',
        'scoreboard players set #holder sgs_ctx 0',
        f'$execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order matches $(cursor) if data entity @s data.sgs.hand[{{key:"nullification"}}] run scoreboard players operation #holder sgs_ctx = @s sgs_seat',
        'execute if score #holder sgs_ctx matches 1.. run return run function sanguosha:trick/ask with storage sanguosha:runtime frame',
        'function sanguosha:trick/advance with storage sanguosha:runtime frame',
    ])
    put('trick/advance',[
        '$scoreboard players set #cursor sgs_ctx $(cursor)',
        '$scoreboard players set #checked sgs_ctx $(checked)',
        'scoreboard players add #cursor sgs_ctx 1','scoreboard players add #checked sgs_ctx 1',
        f'execute if score #cursor sgs_ctx >= {C} sgs_count run scoreboard players set #cursor sgs_ctx 0',
        'execute store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get #cursor sgs_ctx',
        'execute store result storage sanguosha:runtime frame.checked int 1 run scoreboard players get #checked sgs_ctx',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:trick/seek"',
        'function sanguosha:queue/copy',
    ])
    put('trick/ask',[
        'data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',
        'execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get #holder sgs_ctx',
        'data modify storage sanguosha:runtime prompt merge value '+js({'prompt_kind':'nullification','prompt_text':{'text':'可以打出无懈可击，或选择不响应。','color':'yellow'},'accept':'sanguosha:trick/nullify','reject':'sanguosha:trick/pass'}),
        'function sanguosha:prompt/open',
    ])
    put('trick/pass',[
        '$data modify storage sanguosha:runtime frame.actor set value $(effect_actor)',
        'function sanguosha:trick/advance with storage sanguosha:runtime frame',
    ])
    put('trick/nullify',[
        '$data modify storage sanguosha:runtime frame.actor set value $(effect_actor)',
        'data modify storage sanguosha:runtime frame.checked set value -1',
        '$execute if predicate {condition:"minecraft:value_check",value:$(cancelled),range:0} run data modify storage sanguosha:runtime frame.cancelled set value 1',
        '$execute if predicate {condition:"minecraft:value_check",value:$(cancelled),range:1} run data modify storage sanguosha:runtime frame.cancelled set value 0',
        'function sanguosha:trick/advance with storage sanguosha:runtime frame',
    ])
    put('trick/settle',[
        '$execute if predicate {condition:"minecraft:value_check",value:$(cancelled),range:1} run return run function $(on_cancel) with storage sanguosha:runtime frame',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        '$function $(effect) with storage sanguosha:runtime frame',
    ])
    put('trick/delayed',[
        f'$data modify storage sanguosha:runtime delayed set from entity {C} data.sgs.processing[{{id:$(card)}}]',
        '$data modify storage sanguosha:runtime delayed.as_key set value "$(as_key)"',
        '$data modify storage sanguosha:runtime delayed.as_kind set value $(kind)',
        f'data modify entity {T} data.sgs.judges append from storage sanguosha:runtime delayed',
        f'$data remove entity {C} data.sgs.processing[{{id:$(card)}}]',
        'function sanguosha:system/bump',
    ])
    put('trick/ex_nihilo',[f'execute as {A} run function sanguosha:deck/draw {{n:2}}'])
    put('trick/god_salvation',[f'execute as {T} run function sanguosha:health/heal {{n:1}}'])
    put('trick/savage_assault',prompt('slash','南蛮入侵：打出一张杀，否则受到1点伤害。','response/avoided','response/hit'))
    put('trick/archery_attack',prompt('jink','万箭齐发：打出一张闪，否则受到1点伤害。','response/avoided','response/hit'))
    put('trick/duel',[
        'data modify storage sanguosha:runtime frame.need set value 1',
        f'execute if score {A} sgs_hero matches 24 run data modify storage sanguosha:runtime frame.need set value 2',
        *prompt('duel','决斗：按要求连续打出杀，放弃则受到对方造成的伤害。','duel/answered','response/hit'),
    ])
    put('duel/answered',[
        '$data modify storage sanguosha:runtime frame.source set value $(target)',
        '$data modify storage sanguosha:runtime frame.target set value $(source)',
        '$data modify storage sanguosha:runtime frame.actor set value $(target)',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:duel/next"',
        'function sanguosha:queue/copy',
    ])
    put('duel/next',[
        'data modify storage sanguosha:runtime frame.need set value 1',
        f'execute if score {S} sgs_hero matches 24 run data modify storage sanguosha:runtime frame.need set value 2',
        *prompt('duel','决斗：继续打出杀，或放弃并受到伤害。','duel/answered','response/hit'),
    ])
    # These prompts expose only public zone cards; hidden hand cards are mapped
    # to per-window opaque option indices in the UI builder.
    for key in ('dismantlement','snatch'):
        put('trick/'+key,prompt('zone','选择目标手牌、装备区或判定区的一张牌。','response/zone','response/zone',actor='$(source)'))
    put('trick/collateral',prompt('collateral_target','借刀杀人：指定持刀者攻击范围内的第二目标。','collateral/chosen','collateral/chosen',actor='$(source)'))
    put('trick/fire_attack',prompt('fire_show','火攻：请选择展示一张手牌；牌的花色会公开。','fire/shown','fire/shown'))
    put('trick/iron_chain',[
        f'execute if score {T} sgs_chain matches 0 run scoreboard players set #chain_state sgs_ctx 1',
        f'execute if score {T} sgs_chain matches 1 run scoreboard players set #chain_state sgs_ctx 0',
        f'scoreboard players operation {T} sgs_chain = #chain_state sgs_ctx',
        'function sanguosha:system/bump',
    ])
    put('response/avoided','function sanguosha:system/dirty')
    put('response/hit',[
        '$data modify storage sanguosha:runtime frame.actor set value $(target)',
        'data modify storage sanguosha:runtime frame.amount set value 1',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"',
        'function sanguosha:queue/copy',
    ])
    # Slash response preserves precomputed wine/skill damage instead of using
    # the generic one-point failure path of AOE and Duel.
    put('slash/hit',[
        '$data modify storage sanguosha:runtime frame.actor set value $(target)',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"',
        'function sanguosha:queue/copy',
    ])
    put('slash/start',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        'data modify storage sanguosha:runtime frame.ignore_armor set value 0',
        f'execute if data entity {S} data.sgs.equipment.weapon{{key:"qinggang_sword"}} run data modify storage sanguosha:runtime frame.ignore_armor set value 1',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/armor"',
        'function sanguosha:queue/copy',
        'function sanguosha:hooks/slash with storage sanguosha:runtime frame',
    ])
    put('slash/armor',[
        'scoreboard players set #ignore_armor sgs_ctx 0','$scoreboard players set #ignore_armor sgs_ctx $(ignore_armor)',
        f'$execute if score #ignore_armor sgs_ctx matches 0 if data entity {T} data.sgs.equipment.armor{{key:"renwang_shield"}} if predicate {{condition:"minecraft:value_check",value:$(red),range:0}} run return 0',
        f'$execute if score #ignore_armor sgs_ctx matches 0 if data entity {T} data.sgs.equipment.armor{{key:"vine"}} if data storage sanguosha:runtime frame{{element:"normal"}} run return 0',
        'data modify storage sanguosha:runtime frame.need set value 1',
        f'execute if score {S} sgs_hero matches 24 run data modify storage sanguosha:runtime frame.need set value 2',
        'data modify storage sanguosha:runtime frame.responded set value 0',
        *prompt('jink','需要打出闪；可从快捷栏直接出牌，或打开手牌窗口。','slash/avoided','slash/hit'),
    ])
    put('slash/avoided',[
        'function sanguosha:hooks/slash_missed with storage sanguosha:runtime frame',
    ])


if __name__=='__main__':build()
