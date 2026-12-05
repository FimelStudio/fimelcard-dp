"""延时锦囊、改判、天妒与可恢复的判定流程。"""
from sanguosha_codegen import *
from build_sanguosha_cards import prompt


def build():
    put('judge/next',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'execute unless data entity {A} data.sgs.judges[-1] run return 0',
        f'data modify storage sanguosha:runtime delayed set from entity {A} data.sgs.judges[-1]',
        f'data remove entity {A} data.sgs.judges[-1]',
        f'data modify entity {C} data.sgs.processing append from storage sanguosha:runtime delayed',
        push('judge/next',actor='$(actor)'),
        'data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime delayed.id',
        'data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime delayed.as_kind',
        'data modify storage sanguosha:runtime frame.reason set from storage sanguosha:runtime delayed.as_key',
        '$data modify storage sanguosha:runtime frame.target set value $(actor)',
        'data modify storage sanguosha:runtime frame.source set value 0',
        'function sanguosha:judge/schedule_delayed with storage sanguosha:runtime frame',
    ])
    put('judge/schedule_delayed',[
        push('card/cleanup',card='$(card)'),
        'data modify storage sanguosha:runtime frame.effect set value "sanguosha:judge/delayed"',
        'data modify storage sanguosha:runtime frame.on_cancel set value "sanguosha:judge/cancelled"',
        # source=0 is correct for lightning damage, but nullification scanning
        # starts at the judgment owner's place in the living action ring.
        'function sanguosha:trick/start with storage sanguosha:runtime frame',
    ])
    put('judge/cancelled',[
        'execute if data storage sanguosha:runtime frame{reason:"lightning"} run function sanguosha:judge/pass_lightning with storage sanguosha:runtime frame',
    ])
    put('judge/delayed',[
        'data modify storage sanguosha:runtime frame.continuation set value "sanguosha:judge/delayed_result"',
        'function sanguosha:judge/start with storage sanguosha:runtime frame',
    ])
    put('judge/start',[
        'function sanguosha:deck/refill',
        f'data modify entity {C} data.sgs.judgment set value {{id:0,suit:-1,rank:0,red:0,label:"牌堆已空"}}',
        f'execute if data entity {C} data.sgs.deck[0] run data modify entity {C} data.sgs.judgment set from entity {C} data.sgs.deck[0]',
        f'execute if data entity {C} data.sgs.deck[0] run data remove entity {C} data.sgs.deck[0]',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:judge/finish"',
        'function sanguosha:queue/copy',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_hero matches 2 if data entity @s data.sgs.hand[0] run function sanguosha:judge/offer_guicai with storage sanguosha:runtime frame',
        'function sanguosha:system/dirty',
    ])
    put('judge/offer_guicai',[
        'data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',
        'execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get @s sgs_seat',
        'data modify storage sanguosha:runtime prompt merge value '+js({'prompt_kind':'guicai','prompt_text':{'text':'鬼才：可用一张手牌替换当前判定牌；也可放弃。','color':'light_purple'},'accept':'sanguosha:engine/noop','reject':'sanguosha:engine/noop'}),
        'function sanguosha:prompt/open',
    ])
    put('judge/replace',[
        f'execute unless data entity {C} data.sgs.judgment{{id:0}} run data modify entity {C} data.sgs.discard append from entity {C} data.sgs.judgment',
        f'$data modify entity {C} data.sgs.judgment set from entity {A} data.sgs.hand[{{id:$(id)}}]',
        f'$data remove entity {A} data.sgs.hand[{{id:$(id)}}]',
        f'execute as {A} run function sanguosha:hooks/hand_changed',
        'function sanguosha:feedback/skill {key:"guicai"}',
        'function sanguosha:prompt/close',
    ])
    put('judge/finish',[
        f'data modify storage sanguosha:runtime result set from entity {C} data.sgs.judgment',
        'data modify storage sanguosha:runtime frame.jcard set from storage sanguosha:runtime result.id',
        'data modify storage sanguosha:runtime frame.jsuit set from storage sanguosha:runtime result.suit',
        'data modify storage sanguosha:runtime frame.jrank set from storage sanguosha:runtime result.rank',
        'data modify storage sanguosha:runtime frame.jred set from storage sanguosha:runtime result.red',
        f'tellraw {U} [{{text:"[三国杀] 判定结果：",color:"gold"}},{{nbt:"result.label",storage:"sanguosha:runtime"}}]',
        'data modify storage sanguosha:runtime saved_judgment set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.fn set from storage sanguosha:runtime frame.continuation',
        'function sanguosha:queue/copy',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime saved_judgment',
        f'execute if score {A} sgs_hero matches 6 unless data entity {C} data.sgs.judgment{{id:0}} run return run function sanguosha:judge/offer_tiandu with storage sanguosha:runtime frame',
        'function sanguosha:judge/discard',
    ])
    put('judge/offer_tiandu',prompt('optional','天妒：是否获得刚刚生效的判定牌？','judge/gain','judge/discard',actor='$(actor)'))
    put('judge/gain',[
        f'execute unless data entity {C} data.sgs.judgment{{id:0}} run data modify entity {A} data.sgs.hand append from entity {C} data.sgs.judgment',
        f'data remove entity {C} data.sgs.judgment','function sanguosha:system/bump',
        'function sanguosha:feedback/skill {key:"tiandu"}',
    ])
    put('judge/discard',[
        f'execute if data entity {C} data.sgs.judgment.id unless data entity {C} data.sgs.judgment{{id:0}} run data modify entity {C} data.sgs.discard append from entity {C} data.sgs.judgment',
        f'data remove entity {C} data.sgs.judgment','function sanguosha:system/dirty',
    ])
    put('judge/delayed_result',[
        f'$execute if data storage sanguosha:runtime frame{{reason:"indulgence"}} unless predicate {{condition:"minecraft:value_check",value:$(jsuit),range:1}} run scoreboard players set {A} sgs_skipplay 1',
        f'$execute if data storage sanguosha:runtime frame{{reason:"supply_shortage"}} unless predicate {{condition:"minecraft:value_check",value:$(jsuit),range:2}} run scoreboard players set {A} sgs_skipdraw 1',
        'execute if data storage sanguosha:runtime frame{reason:"lightning"} run function sanguosha:judge/lightning with storage sanguosha:runtime frame',
        'function sanguosha:system/dirty',
    ])
    put('judge/lightning',[
        'scoreboard players set #struck sgs_ctx 0',
        '$execute if predicate {condition:"minecraft:value_check",value:$(jsuit),range:0} if predicate {condition:"minecraft:value_check",value:$(jrank),range:{min:2,max:9}} run scoreboard players set #struck sgs_ctx 1',
        'execute unless score #struck sgs_ctx matches 1 run return run function sanguosha:judge/pass_lightning with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.amount set value 3',
        'data modify storage sanguosha:runtime frame.source set value 0',
        'data modify storage sanguosha:runtime frame.element set value "thunder"',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"','function sanguosha:queue/copy',
    ])
    put('judge/pass_lightning',[
        f'scoreboard players operation #lightning_order sgs_ctx = {A} sgs_order',
        'scoreboard players set #lightning_found sgs_ctx 0',
        *['execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan']*8,
        'function sanguosha:system/dirty',
    ])
    put('judge/lightning_scan',[
        'scoreboard players add #lightning_order sgs_ctx 1',
        f'execute if score #lightning_order sgs_ctx >= {C} sgs_count run scoreboard players set #lightning_order sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order = #lightning_order sgs_ctx unless data entity @s data.sgs.judges[{{as_key:"lightning"}}] run function sanguosha:judge/lightning_move with storage sanguosha:runtime frame',
    ])
    put('judge/lightning_move',[
        f'$execute unless data entity {C} data.sgs.processing[{{id:$(card)}}] run return 0',
        f'$data modify storage sanguosha:runtime moved_delayed set from entity {C} data.sgs.processing[{{id:$(card)}}]',
        'data modify storage sanguosha:runtime moved_delayed.as_key set value "lightning"',
        'data modify storage sanguosha:runtime moved_delayed.as_kind set value 21',
        'data modify entity @s data.sgs.judges append from storage sanguosha:runtime moved_delayed',
        f'$data remove entity {C} data.sgs.processing[{{id:$(card)}}]',
        'scoreboard players set #lightning_found sgs_ctx 1',
    ])


if __name__=='__main__':build()
