"""响应手牌、群体锦囊、火攻、借刀和牌区选择。"""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS
from build_sanguosha_cards import prompt


def build():
    put('response/card',[
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'execute store result storage sanguosha:runtime response.owner int 1 run scoreboard players get {A} sgs_seat',
        'scoreboard players set #eligible sgs_ctx 0',
        'function sanguosha:response/eligibility',
        f'execute unless score #eligible sgs_ctx matches 1 as {O} run return run function sanguosha:feedback/notice '+js({'text':{'text':'这张牌不能用于当前响应；手牌已保留。','color':'red'}}),
        'execute if data storage sanguosha:runtime frame{prompt_kind:"fire_show"} run return run function sanguosha:fire/shown_card with storage sanguosha:runtime response',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"guicai"} run return run function sanguosha:judge/replace with storage sanguosha:runtime response',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"collateral_slash"} run return run function sanguosha:collateral/response with storage sanguosha:runtime response',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"blade_slash"} run return run function sanguosha:collateral/response with storage sanguosha:runtime response',
        'execute if data storage sanguosha:runtime frame{accept:"sanguosha:lord/helped",suspended:0} run return run function sanguosha:lord/active_response',
        f'execute if score {A} sgs_seat = {C} sgs_turn if score {C} sgs_phase matches 4 if data storage sanguosha:runtime response{{as_slash:1}} run scoreboard players set {A} sgs_slashany 1',
        'function sanguosha:response/count with storage sanguosha:runtime frame',
        'function sanguosha:response/discard_cost with storage sanguosha:runtime response',
    ])
    put('response/eligibility',[
        'data modify storage sanguosha:runtime response.effective_kind set from storage sanguosha:runtime response.kind',
        # Physical ownership and the response actor are verified by input/card.
        'execute if data storage sanguosha:runtime frame{prompt_kind:"nullification"} if data storage sanguosha:runtime response{key:"nullification"} run scoreboard players set #eligible sgs_ctx 1',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} run function sanguosha:response/can_jink',
        *[f'execute if data storage sanguosha:runtime frame{{prompt_kind:"{kind}"}} run function sanguosha:response/can_slash' for kind in ('slash','duel','collateral_slash','blade_slash')],
        'execute if data storage sanguosha:runtime frame{prompt_kind:"double_sword"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"rescue"} run function sanguosha:response/can_rescue',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"guicai"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"fire_show"} if data storage sanguosha:runtime response{zone:"hand"} run scoreboard players set #eligible sgs_ctx 1',
        'execute if data storage sanguosha:runtime frame{prompt_kind:"fire_cost"} run function sanguosha:fire/check_suit with storage sanguosha:runtime frame',
    ])
    put('response/can_jink',[
        'data modify storage sanguosha:runtime response.effective_kind set value 2',
        'execute if data storage sanguosha:runtime response{key:"jink"} run scoreboard players set #eligible sgs_ctx 1',
        f'execute if score {A} sgs_hero matches 7 if data storage sanguosha:runtime response{{red:0,zone:"hand"}} run scoreboard players set #eligible sgs_ctx 1',
        *[f'execute if score {A} sgs_hero matches 12 if data storage sanguosha:runtime response{{key:"{key}",zone:"hand"}} run scoreboard players set #eligible sgs_ctx 1' for key in ('slash','fire_slash','thunder_slash')],
    ])
    put('response/can_slash',[
        'data modify storage sanguosha:runtime response.effective_kind set value 1',
        'execute if data storage sanguosha:runtime response{kind:5} run data modify storage sanguosha:runtime response.effective_kind set value 5',
        'execute if data storage sanguosha:runtime response{kind:6} run data modify storage sanguosha:runtime response.effective_kind set value 6',
        *[f'execute if data storage sanguosha:runtime response{{key:"{key}"}} run scoreboard players set #eligible sgs_ctx 1' for key in ('slash','fire_slash','thunder_slash')],
        f'execute if score {A} sgs_hero matches 9 if data storage sanguosha:runtime response{{red:1}} run scoreboard players set #eligible sgs_ctx 1',
        f'execute if score {A} sgs_hero matches 12 if data storage sanguosha:runtime response{{key:"jink",zone:"hand"}} run scoreboard players set #eligible sgs_ctx 1',
        'execute if score #eligible sgs_ctx matches 1 run data modify storage sanguosha:runtime response.as_slash set value 1',
    ])
    put('response/can_rescue',[
        'data modify storage sanguosha:runtime response.effective_kind set value 3',
        'execute if data storage sanguosha:runtime response{key:"analeptic"} run data modify storage sanguosha:runtime response.effective_kind set value 4',
        'execute if data storage sanguosha:runtime response{key:"peach"} run scoreboard players set #eligible sgs_ctx 1',
        f'execute if score {A} sgs_seat = {T} sgs_seat if data storage sanguosha:runtime response{{key:"analeptic"}} run scoreboard players set #eligible sgs_ctx 1',
        f'execute if score {A} sgs_hero matches 23 unless score {A} sgs_seat = {C} sgs_turn if data storage sanguosha:runtime response{{red:1}} run scoreboard players set #eligible sgs_ctx 1',
    ])
    put('response/discard_cost',[
        f'tag {A} remove sgs.actor',
        f'$execute as {B} if score @s sgs_seat matches $(owner) run tag @s add sgs.actor',
        f'$execute if data storage sanguosha:runtime response{{zone:"hand"}} as {A} run function sanguosha:card/discard {{id:$(id)}}',
        f'$execute unless data storage sanguosha:runtime response{{zone:"hand"}} as {A} run function sanguosha:equipment/remove {{slot:"$(zone)",to:0}}',
        'function sanguosha:feedback/response with storage sanguosha:runtime response',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
    ])
    put('response/count',[
        '$scoreboard players set #remaining sgs_ctx $(need)',
        'scoreboard players remove #remaining sgs_ctx 1',
        f'execute if score #remaining sgs_ctx matches 1.. store result entity {C} data.sgs.prompt.need int 1 run scoreboard players get #remaining sgs_ctx',
        f'execute if score #remaining sgs_ctx matches 1.. run data remove entity {C} data.sgs.prompt.diagram_used',
        f'execute if score #remaining sgs_ctx matches 1.. run data remove entity {C} data.sgs.prompt.lord_used',
        'execute if score #remaining sgs_ctx matches 1.. run function sanguosha:system/bump',
        'execute if score #remaining sgs_ctx matches 1.. run return run function sanguosha:prompt/suspend',
        'function sanguosha:prompt/accept',
    ])
    put('trick/mass',[
        'data modify storage sanguosha:runtime mass set from storage sanguosha:runtime frame',
        f'execute store result storage sanguosha:runtime mass.start int 1 run scoreboard players get {A} sgs_order',
        'data modify storage sanguosha:runtime mass.amount set value 1',
        'execute if data storage sanguosha:runtime mass{kind:14} run function sanguosha:grace/prepare with storage sanguosha:runtime mass',
        f'execute if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 run return run function sanguosha:trick/mass_direction with storage sanguosha:runtime mass',
        'function sanguosha:trick/mass_enqueue with storage sanguosha:runtime mass',
    ])
    put('trick/mass_direction',prompt('direction','选择这张群体锦囊的结算方向。','trick/direction_chosen','trick/direction_chosen',actor='$(source)'))
    put('trick/direction_chosen',[
        'data modify storage sanguosha:runtime mass set from storage sanguosha:runtime frame',
        f'execute store result storage sanguosha:runtime mass.start int 1 run scoreboard players get {S} sgs_order',
        'function sanguosha:trick/mass_enqueue with storage sanguosha:runtime mass',
    ])
    put('trick/mass_enqueue',[
        f'scoreboard players operation #mass_scan sgs_ctx = {C} sgs_count',
        'function sanguosha:trick/mass_loop with storage sanguosha:runtime mass',
    ])
    put('trick/mass_loop',[
        'execute if score #mass_scan sgs_ctx matches ..0 run return 0',
        'scoreboard players remove #mass_scan sgs_ctx 1',
        '$scoreboard players set #mass_order sgs_ctx $(start)',
        'scoreboard players operation #mass_order sgs_ctx += #mass_scan sgs_ctx',
        f'execute if score {C} sgs_direction matches -1 run scoreboard players operation #mass_order sgs_ctx -= #mass_scan sgs_ctx',
        f'execute if score {C} sgs_direction matches -1 run scoreboard players operation #mass_order sgs_ctx -= #mass_scan sgs_ctx',
        f'execute if score #mass_order sgs_ctx matches ..-1 run scoreboard players operation #mass_order sgs_ctx += {C} sgs_count',
        f'scoreboard players operation #mass_order sgs_ctx %= {C} sgs_count',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order = #mass_order sgs_ctx run function sanguosha:trick/mass_target with storage sanguosha:runtime mass',
        'function sanguosha:trick/mass_loop with storage sanguosha:runtime mass',
    ])
    put('trick/mass_target',[
        '$scoreboard players set #mass_source sgs_ctx $(source)',
        'execute if score @s sgs_seat = #mass_source sgs_ctx if data storage sanguosha:runtime mass{kind:11} run return 0',
        'execute if score @s sgs_seat = #mass_source sgs_ctx if data storage sanguosha:runtime mass{kind:12} run return 0',
        'execute if data entity @s data.sgs.equipment.armor{key:"vine"} if data storage sanguosha:runtime mass{kind:11} run return 0',
        'execute if data entity @s data.sgs.equipment.armor{key:"vine"} if data storage sanguosha:runtime mass{kind:12} run return 0',
        'data modify storage sanguosha:runtime queued set from storage sanguosha:runtime mass',
        'data modify storage sanguosha:runtime queued.fn set value "sanguosha:trick/start"',
        'execute store result storage sanguosha:runtime queued.target int 1 run scoreboard players get @s sgs_seat',
        *[f'execute if data storage sanguosha:runtime mass{{kind:{kind}}} run data modify storage sanguosha:runtime queued.effect set value "sanguosha:trick/{key}"' for kind,key in ((11,'savage_assault'),(12,'archery_attack'),(13,'god_salvation'),(14,'amazing_grace'))],
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime queued',
    ])
    put('grace/prepare',[
        f'data modify entity {C} data.sgs.market set value []',
        f'scoreboard players operation #market_left sgs_ctx = {C} sgs_count',
        'function sanguosha:grace/reveal',
        push('grace/cleanup'),
    ])
    put('grace/reveal',[
        'execute if score #market_left sgs_ctx matches ..0 run return 0',
        'scoreboard players remove #market_left sgs_ctx 1','function sanguosha:deck/refill',
        f'execute unless data entity {C} data.sgs.deck[0] run return 0',
        f'data modify entity {C} data.sgs.market append from entity {C} data.sgs.deck[0]',
        f'data remove entity {C} data.sgs.deck[0]','function sanguosha:grace/reveal',
    ])
    put('grace/cleanup',[
        f'data modify entity {C} data.sgs.discard append from entity {C} data.sgs.market[]',
        f'data modify entity {C} data.sgs.market set value []','function sanguosha:system/dirty',
    ])
    put('trick/amazing_grace',[
        f'execute unless data entity {C} data.sgs.market[0] run return 0',
        *prompt('grace','五谷丰登：从亮出的牌中选择一张获得。','grace/chosen','grace/first'),
    ])
    put('grace/first',[
        f'data modify entity {T} data.sgs.hand append from entity {C} data.sgs.market[0]',
        f'data remove entity {C} data.sgs.market[0]','function sanguosha:system/bump',
    ])
    put('grace/chosen',[
        f'$execute unless data entity {C} data.sgs.market[{{id:$(offered_card)}}] run return 0',
        f'$data modify entity {T} data.sgs.hand append from entity {C} data.sgs.market[{{id:$(offered_card)}}]',
        f'$data remove entity {C} data.sgs.market[{{id:$(offered_card)}}]','function sanguosha:system/bump',
    ])
    put('trick/chain_selection',[
        # The initial use only enters a zero-to-two target choice. A remembered
        # crosshair target must never imply either a link or an automatic recast.
        'data modify storage sanguosha:runtime frame.target set value 0',
        'data modify storage sanguosha:runtime frame.targets set value []',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:rules/validate with storage sanguosha:runtime frame',
        'execute unless score #legal sgs_ctx matches 1 run return 0',
        'data modify storage sanguosha:runtime frame.skill set value "iron_chain"',
        'function sanguosha:skill/select with storage sanguosha:runtime frame',
        f'execute as {U} if score @s sgs_seat = {C} sgs_need at @s run function sanguosha:ui/open',
    ])
    put('skill/apply_iron_chain',[
        'data modify storage sanguosha:runtime frame.target set value 0',
        'execute unless data storage sanguosha:runtime frame.targets[0] run data modify storage sanguosha:runtime frame.recast set value 1',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:action/commit with storage sanguosha:runtime frame',
    ])
    put('trick/chain_choose',[
        f'execute unless entity {T} unless data storage sanguosha:runtime frame.targets[0] as {A} run function sanguosha:deck/draw {{n:1}}',
        f'execute unless entity {T} unless data storage sanguosha:runtime frame.targets[0] run return 0',
        'execute unless data storage sanguosha:runtime frame.targets[0] run function sanguosha:trick/chain_seed',
        'data modify storage sanguosha:runtime frame.effect set value "sanguosha:trick/iron_chain"',
        'data modify storage sanguosha:runtime chain_targets set from storage sanguosha:runtime frame.targets',
        'data modify storage sanguosha:runtime chain_action set from storage sanguosha:runtime frame',
        'function sanguosha:trick/chain_loop',
    ])
    put('trick/chain_seed',[
        'data modify storage sanguosha:runtime frame.targets append value 0',
        f'execute store result storage sanguosha:runtime frame.targets[0] int 1 run scoreboard players get {T} sgs_seat',
    ])
    put('trick/chain_loop',[
        'execute unless data storage sanguosha:runtime chain_targets[-1] run return 0',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime chain_action',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime chain_targets[-1]',
        'data remove storage sanguosha:runtime chain_targets[-1]',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:trick/start"',
        'function sanguosha:queue/copy','function sanguosha:trick/chain_loop',
    ])
    put('fire/shown_card',[
        # Reveal only the selected card, never serialize the rest of the hand.
        f'tellraw {U} [{{text:"[三国杀] 火攻展示：",color:"gold"}},{{nbt:"response.label",storage:"sanguosha:runtime",interpret:false}}]',
        'data modify storage sanguosha:runtime shown set from storage sanguosha:runtime response',
        'function sanguosha:prompt/close',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt',
        'data modify storage sanguosha:runtime frame.suit set from storage sanguosha:runtime shown.suit',
        'function sanguosha:fire/ask_cost with storage sanguosha:runtime frame',
    ])
    put('fire/ask_cost',prompt('fire_cost','弃一张与展示牌同花色的手牌，可造成1点火焰伤害；也可放弃。','fire/hit','engine/noop',actor='$(source)'))
    put('fire/check_suit',[
        '$execute if data storage sanguosha:runtime response{suit:$(suit),zone:"hand"} run scoreboard players set #eligible sgs_ctx 1',
    ])
    put('fire/hit',[
        'data modify storage sanguosha:runtime frame.amount set value 1',
        'data modify storage sanguosha:runtime frame.element set value "fire"',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"','function sanguosha:queue/copy',
    ])
    put('collateral/chosen',[
        'data modify storage sanguosha:runtime frame.lender set from storage sanguosha:runtime frame.target',
        'data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.offered_card',
        'data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.lender',
        'function sanguosha:collateral/ask with storage sanguosha:runtime frame',
    ])
    put('collateral/ask',prompt('collateral_slash','借刀杀人：向指定目标使用杀，否则把武器交给锦囊使用者。','collateral/used','collateral/surrender',actor='$(lender)'))
    put('collateral/surrender',[
        f'execute unless data entity {A} data.sgs.equipment.weapon.id run return 0',
        f'data modify entity {S} data.sgs.hand append from entity {A} data.sgs.equipment.weapon',
        f'execute as {A} run function sanguosha:equipment/remove {{slot:"weapon",to:1}}',
        'function sanguosha:system/bump',
    ])
    put('collateral/response',[
        f'$execute as {A} run function sanguosha:card/commit {{id:$(id)}}',
        push('card/cleanup',card='$(id)'),
        'data modify storage sanguosha:runtime offered set from storage sanguosha:runtime response',
        'function sanguosha:prompt/close',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt',
        'data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime offered.id',
        'data modify storage sanguosha:runtime frame.red set from storage sanguosha:runtime offered.red',
        'data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor',
        'data modify storage sanguosha:runtime frame.amount set value 1',
        'data modify storage sanguosha:runtime frame.element set value "normal"',
        'execute if data storage sanguosha:runtime offered{key:"fire_slash"} run data modify storage sanguosha:runtime frame.element set value "fire"',
        'execute if data storage sanguosha:runtime offered{key:"thunder_slash"} run data modify storage sanguosha:runtime frame.element set value "thunder"',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"','function sanguosha:queue/copy',
    ])
    put('collateral/used','return 1')
    put('response/zone',[
        # The UI stores an opaque option -> card/zone mapping on the controller.
        'data remove storage sanguosha:runtime choice',
        f'data modify storage sanguosha:runtime choice set from entity {C} data.sgs.chosen_option',
        'execute unless data storage sanguosha:runtime choice.id run return 0',
        'function sanguosha:response/zone_apply with storage sanguosha:runtime choice',
    ])
    put('response/zone_apply',[
        'data remove storage sanguosha:runtime taken',
        f'$execute if data storage sanguosha:runtime choice{{zone:"hand"}} run data modify storage sanguosha:runtime taken set from entity {T} data.sgs.hand[{{id:$(id)}}]',
        f'$execute if data storage sanguosha:runtime choice{{zone:"judge"}} run data modify storage sanguosha:runtime taken set from entity {T} data.sgs.judges[{{id:$(id)}}]',
        *[f'$execute if data storage sanguosha:runtime choice{{zone:"{slot}"}} run data modify storage sanguosha:runtime taken set from entity {T} data.sgs.equipment.{slot}' for slot in ('weapon','armor','offhorse','defhorse')],
        'execute unless data storage sanguosha:runtime taken.id run return 0',
        'data remove storage sanguosha:runtime taken.as_kind','data remove storage sanguosha:runtime taken.as_key',
        f'execute if data storage sanguosha:runtime frame{{kind:9}} run data modify entity {S} data.sgs.hand append from storage sanguosha:runtime taken',
        f'execute unless data storage sanguosha:runtime frame{{kind:9}} run data modify entity {C} data.sgs.discard append from storage sanguosha:runtime taken',
        f'$execute if data storage sanguosha:runtime choice{{zone:"hand"}} run data remove entity {T} data.sgs.hand[{{id:$(id)}}]',
        f'$execute if data storage sanguosha:runtime choice{{zone:"hand"}} as {T} run function sanguosha:hooks/hand_changed',
        f'$execute if data storage sanguosha:runtime choice{{zone:"judge"}} run data remove entity {T} data.sgs.judges[{{id:$(id)}}]',
        *[f'execute if data storage sanguosha:runtime choice{{zone:"{slot}"}} as {T} run function sanguosha:equipment/remove {{slot:"{slot}",to:1}}' for slot in ('weapon','armor','offhorse','defhorse')],
        'function sanguosha:system/bump',
    ])


if __name__=='__main__':build()
