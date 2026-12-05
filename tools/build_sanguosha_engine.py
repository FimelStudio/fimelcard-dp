"""三国杀持久事件队列、牌区移动、回合、响应与伤害。"""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS,HEROES,SKILLS,deck


def build():
    put('catalog/load',[
        'data modify storage sanguosha:catalog cards set value '+js(deck()),
        'data modify storage sanguosha:catalog card_types set value '+js(list(CARDS.values())),
        'data modify storage sanguosha:catalog heroes set value '+js(HEROES),
        'data modify storage sanguosha:catalog skills set value '+js(list(SKILLS.values())),
    ])
    put('system/context',[
        'scoreboard players operation #table sgs_ctx = @s ct_id',
        f'tag @e[tag=sgs.current] remove sgs.current',
        f'tag {B} remove sgs.board',f'tag {U} remove sgs.audience',
        'tag @s add sgs.current',
        'execute as @e[type=minecraft:marker,tag=sgs.part] if score @s ct_id = #table sgs_ctx run tag @s add sgs.board',
        'execute as @a[tag=sgs.player,tag=ct.player] if score @s sgs_table = #table sgs_ctx if score @s ct_id = #table sgs_ctx run tag @s add sgs.audience',
    ])
    put('system/player_context',[
        'scoreboard players set #found sgs_ctx 0',
        'scoreboard players operation #input_table sgs_ctx = @s sgs_table',
        'execute as @e[type=minecraft:marker,tag=sgs.controller] if score @s ct_id = #input_table sgs_ctx at @s run function sanguosha:system/context',
        f'execute if entity {C} if score {C} ct_id = #input_table sgs_ctx run scoreboard players set #found sgs_ctx 1',
    ])
    put('engine/noop','return 1')
    put('queue/push',[
        'data modify storage sanguosha:runtime queued set value '+js(FRAME),
        '$data modify storage sanguosha:runtime queued merge value $(event)',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime queued',
    ])
    put('queue/copy',f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime frame')
    put('queue/context',[
        *[f'tag @e[tag=sgs.{tag}] remove sgs.{tag}' for tag in ('actor','source','target')],
        *[f'$execute as {B} if score @s sgs_seat matches $({tag}) run tag @s add sgs.{tag}' for tag in ('actor','source','target')],
    ])
    put('queue/step',[
        f'execute unless score {C} sgs_state matches 2 run return 0',
        f'execute if score {C} sgs_wait matches 1 run return 0',
        f'execute unless data entity {C} data.sgs.queue[0] run return 0',
        f'data modify storage sanguosha:runtime frame set from entity {C} data.sgs.queue[0]',
        f'data remove entity {C} data.sgs.queue[0]',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:queue/run with storage sanguosha:runtime frame',
    ])
    put('queue/run','$function $(fn) with storage sanguosha:runtime frame')
    put('engine/tick',[
        'execute if score @s ct_paused matches 1 run return 0',
        'function sanguosha:system/context',
        *['function sanguosha:queue/step']*8,
        'function sanguosha:targeting/tick',
        f'execute if score @s sgs_dirty matches 1 run function sanguosha:system/refresh',
        'scoreboard players add @s sgs_clock 1',
        'execute if score @s sgs_clock matches 5.. run function sanguosha:system/slow_tick',
    ])
    put('system/dirty',[f'scoreboard players set {C} sgs_dirty 1'])
    put('system/bump',[
        f'scoreboard players add {C} sgs_epoch 1',
        f'execute if score {C} sgs_epoch matches 1000001.. run scoreboard players set {C} sgs_epoch 1',
        'function sanguosha:system/dirty',
    ])
    # Fisher-Yates by random removal; the source and output belong to the same
    # uninterrupted function chain, never shared across ticks or tables.
    put('deck/shuffle',[
        'data modify storage sanguosha:shuffle output set value []',
        'function sanguosha:deck/shuffle_loop',
    ])
    put('deck/shuffle_loop',[
        'execute unless data storage sanguosha:shuffle pool[0] run return 0',
        'execute store result score #pool sgs_ctx run data get storage sanguosha:shuffle pool',
        'scoreboard players remove #pool sgs_ctx 1',
        'execute store result storage sanguosha:shuffle last int 1 run scoreboard players get #pool sgs_ctx',
        'function sanguosha:deck/random_index with storage sanguosha:shuffle',
        'function sanguosha:deck/shuffle_take with storage sanguosha:shuffle',
        'function sanguosha:deck/shuffle_loop',
    ])
    put('deck/random_index','$execute store result storage sanguosha:shuffle index int 1 run random value 0..$(last)')
    put('deck/shuffle_take',[
        '$data modify storage sanguosha:shuffle output append from storage sanguosha:shuffle pool[$(index)]',
        '$data remove storage sanguosha:shuffle pool[$(index)]',
    ])
    put('deck/refill',[
        f'execute if data entity {C} data.sgs.deck[0] run return 1',
        f'execute unless data entity {C} data.sgs.discard[0] run return 0',
        f'data modify storage sanguosha:shuffle pool set from entity {C} data.sgs.discard',
        f'data modify entity {C} data.sgs.discard set value []',
        'function sanguosha:deck/shuffle',
        f'data modify entity {C} data.sgs.deck set from storage sanguosha:shuffle output',
        tell('牌堆耗尽，已将弃牌堆重新洗入。','gray'),
    ])
    put('deck/draw',[
        '$data modify storage sanguosha:draw args set value {remaining:$(n)}',
        'function sanguosha:deck/draw_loop',
    ])
    put('deck/draw_loop',[
        'execute unless data storage sanguosha:draw args{remaining:0} run function sanguosha:deck/draw_one',
    ])
    put('deck/draw_one',[
        'execute unless score @s sgs_alive matches 1 run return 0',
        'function sanguosha:deck/refill',
        f'execute unless data entity {C} data.sgs.deck[0] run return 0',
        f'data modify entity @s data.sgs.hand append from entity {C} data.sgs.deck[0]',
        f'data remove entity {C} data.sgs.deck[0]',
        'execute store result score #draw_left sgs_ctx run data get storage sanguosha:draw args.remaining',
        'scoreboard players remove #draw_left sgs_ctx 1',
        'execute store result storage sanguosha:draw args.remaining int 1 run scoreboard players get #draw_left sgs_ctx',
        'function sanguosha:system/dirty',
        'execute if score #draw_left sgs_ctx matches 1.. run function sanguosha:deck/draw_one',
    ])
    put('card/read',[
        '$data modify storage sanguosha:runtime card set from storage sanguosha:catalog cards[$(index)]',
    ])
    put('card/discard',[
        '$execute unless data entity @s data.sgs.hand[{id:$(id)}] run return 0',
        f'$data modify entity {C} data.sgs.discard append from entity @s data.sgs.hand[{{id:$(id)}}]',
        '$data remove entity @s data.sgs.hand[{id:$(id)}]',
        'function sanguosha:hooks/hand_changed',
        'function sanguosha:system/bump',
    ])
    put('card/commit',[
        '$execute unless data entity @s data.sgs.hand[{id:$(id)}] run return 0',
        f'$data modify entity {C} data.sgs.processing append from entity @s data.sgs.hand[{{id:$(id)}}]',
        '$data remove entity @s data.sgs.hand[{id:$(id)}]',
        'function sanguosha:hooks/hand_changed',
        'function sanguosha:system/bump',
    ])
    put('card/cleanup',[
        f'$execute unless data entity {C} data.sgs.processing[{{id:$(card)}}] run return 0',
        f'$data modify entity {C} data.sgs.discard append from entity {C} data.sgs.processing[{{id:$(card)}}]',
        f'$data remove entity {C} data.sgs.processing[{{id:$(card)}}]',
        'function sanguosha:system/dirty',
    ])
    put('card/give',[
        '$execute unless data entity @s data.sgs.hand[{id:$(id)}] run return 0',
        f'$data modify entity {T} data.sgs.hand append from entity @s data.sgs.hand[{{id:$(id)}}]',
        '$data remove entity @s data.sgs.hand[{id:$(id)}]',
        'function sanguosha:hooks/hand_changed',
        'function sanguosha:system/bump',
    ])
    # Distances use the frozen order of living roles, not actual seat gaps.
    put('rules/distance',[
        'scoreboard players set #distance sgs_ctx 0',
        f'scoreboard players operation #from sgs_ctx = {A} sgs_order',
        f'scoreboard players operation #to sgs_ctx = {T} sgs_order',
        f'execute as {B} if score @s sgs_alive matches 1 run function sanguosha:rules/count_between',
        'scoreboard players set #living sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 run scoreboard players add #living sgs_ctx 1',
        'scoreboard players operation #opposite sgs_ctx = #living sgs_ctx',
        'scoreboard players operation #opposite sgs_ctx -= #distance sgs_ctx',
        'scoreboard players operation #distance sgs_ctx < #opposite sgs_ctx',
        f'execute if data entity {A} data.sgs.equipment.offhorse.id run scoreboard players remove #distance sgs_ctx 1',
        f'execute if score {A} sgs_hero matches 13 run scoreboard players remove #distance sgs_ctx 1',
        f'execute if data entity {T} data.sgs.equipment.defhorse.id run scoreboard players add #distance sgs_ctx 1',
        'execute if data storage sanguosha:runtime frame{zone:"offhorse"} run scoreboard players add #distance sgs_ctx 1',
        'execute if score #distance sgs_ctx matches ..0 run scoreboard players set #distance sgs_ctx 1',
    ])
    put('rules/count_between',[
        'execute if score #from sgs_ctx < #to sgs_ctx if score @s sgs_order > #from sgs_ctx if score @s sgs_order <= #to sgs_ctx run scoreboard players add #distance sgs_ctx 1',
        'execute if score #from sgs_ctx > #to sgs_ctx if score @s sgs_order > #from sgs_ctx run scoreboard players add #distance sgs_ctx 1',
        'execute if score #from sgs_ctx > #to sgs_ctx if score @s sgs_order <= #to sgs_ctx run scoreboard players add #distance sgs_ctx 1',
    ])
    put('rules/range',[
        'scoreboard players set #range sgs_ctx 1',
        f'execute if data entity {A} data.sgs.equipment.weapon.range store result score #range sgs_ctx run data get entity {A} data.sgs.equipment.weapon.range',
        'execute if data storage sanguosha:runtime frame{zone:"weapon"} run scoreboard players set #range sgs_ctx 1',
    ])
    # A response owns its own actor; it must never borrow turn permissions.
    put('prompt/open',[
        f'data remove entity {C} data.sgs.chosen_option',
        f'data modify entity {C} data.sgs.prompt set from storage sanguosha:runtime prompt',
        f'scoreboard players set {C} sgs_wait 1',
        f'execute store result score {C} sgs_need run data get storage sanguosha:runtime prompt.actor',
        'function sanguosha:system/bump',
        'function sanguosha:feedback/prompt',
    ])
    put('prompt/close',[
        f'data modify storage sanguosha:runtime prompt set from entity {C} data.sgs.prompt',
        f'data remove entity {C} data.sgs.prompt',
        f'scoreboard players set {C} sgs_wait 0',f'scoreboard players set {C} sgs_need 0',
        'function sanguosha:system/bump',
    ])
    put('prompt/pass',[
        'function sanguosha:prompt/close',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:prompt/reject with storage sanguosha:runtime prompt',
    ])
    put('prompt/reject','$function $(reject) with storage sanguosha:runtime prompt')
    put('prompt/accept',[
        'function sanguosha:prompt/close',
        'data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:prompt/accepted with storage sanguosha:runtime prompt',
    ])
    put('prompt/accepted','$function $(accept) with storage sanguosha:runtime prompt')
    put('prompt/suspend',[
        'function sanguosha:prompt/close',
        f'scoreboard players add {C} sgs_seq 1',
        # Preserve the parent's own continuation link. Only the child receives
        # this new suspension ID; nested armour/lord responses need both links.
        f'execute store result storage sanguosha:runtime suspension.suspended int 1 run scoreboard players get {C} sgs_seq',
        'function sanguosha:prompt/save_suspend with storage sanguosha:runtime suspension',
        'data modify storage sanguosha:runtime prompt.suspended set from storage sanguosha:runtime suspension.suspended',
    ])
    put('prompt/save_suspend',[
        f'$data modify entity {C} data.sgs.suspended.p$(suspended) set from storage sanguosha:runtime prompt',
        push('prompt/resume',suspended='$(suspended)'),
    ])
    put('prompt/resume',[
        f'$execute unless data entity {C} data.sgs.suspended.p$(suspended) run return 0',
        f'$data modify storage sanguosha:runtime prompt set from entity {C} data.sgs.suspended.p$(suspended)',
        f'$data remove entity {C} data.sgs.suspended.p$(suspended)',
        'function sanguosha:prompt/open',
    ])
    # Turn phases are queue entries. Nested judgments and dying prompts finish
    # before the next entry can execute, including after /reload.
    put('turn/begin',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'execute if score {A} sgs_face matches 1 run return run function sanguosha:turn/turned with storage sanguosha:runtime frame',
        f'$scoreboard players set {C} sgs_turn $(actor)',
        f'execute if score {C} sgs_phase matches 0 as {U} run function sanguosha:audio/stop_music',
        f'scoreboard players set {C} sgs_phase 1',
        *[f'scoreboard players set {A} {name} 0' for name in ('sgs_slash','sgs_slashany','sgs_drunk','sgs_luoyi','sgs_skipdraw','sgs_skipplay','sgs_rende','sgs_rendeheal','sgs_wineused')],
        f'data modify entity {A} data.sgs.used set value []',
        say_action('的回合开始。'),
        '$'+event('turn/after_prepare',actor='$(actor)').replace('"$(actor)"','$(actor)'),
        'function sanguosha:hooks/prepare with storage sanguosha:runtime frame',
        'function sanguosha:system/bump',
    ])
    put('turn/turned',[
        f'scoreboard players set {A} sgs_face 0',
        say_action('翻回正面，跳过本回合。'),
        '$'+event('turn/next',actor='$(actor)').replace('"$(actor)"','$(actor)'),
    ])
    put('turn/after_prepare',[
        f'scoreboard players set {C} sgs_phase 2',
        '$'+event('turn/draw',actor='$(actor)').replace('"$(actor)"','$(actor)'),
        '$'+event('judge/next',actor='$(actor)').replace('"$(actor)"','$(actor)'),
    ])
    put('turn/draw',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'scoreboard players set {C} sgs_phase 3',
        '$'+event('turn/play',actor='$(actor)').replace('"$(actor)"','$(actor)'),
        f'execute if score {A} sgs_skipdraw matches 1 run return 0',
        'function sanguosha:hooks/draw with storage sanguosha:runtime frame',
    ])
    put('turn/draw_normal',[
        f'execute as {A} run function sanguosha:deck/draw {{n:2}}',
    ])
    put('turn/play',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'execute if score {A} sgs_skipplay matches 1 run return run function sanguosha:turn/discard with storage sanguosha:runtime frame',
        f'scoreboard players set {C} sgs_phase 4',
        'function sanguosha:system/bump',
    ])
    put('turn/discard',[
        f'execute unless score {A} sgs_alive matches 1 run return 0',
        f'scoreboard players set {C} sgs_phase 5',
        'function sanguosha:hooks/discard with storage sanguosha:runtime frame',
    ])
    put('turn/discard_check',[
        f'execute store result score #hand_count sgs_ctx run data get entity {A} data.sgs.hand',
        f'execute if score #hand_count sgs_ctx <= {A} sgs_hp run return run function sanguosha:turn/finish with storage sanguosha:runtime frame',
        'function sanguosha:system/bump',
    ])
    put('turn/finish',[
        f'scoreboard players set {C} sgs_phase 6',
        '$'+event('turn/next',actor='$(actor)').replace('"$(actor)"','$(actor)'),
        'function sanguosha:hooks/finish with storage sanguosha:runtime frame',
    ])
    put('turn/next',[
        f'execute if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 run return run function sanguosha:team/next_unit with storage sanguosha:runtime frame',
        f'scoreboard players operation #next_order sgs_ctx = {A} sgs_order',
        'scoreboard players set #chosen sgs_ctx 0',
        *[f'execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance']*8,
        'execute if score #chosen sgs_ctx matches 1 run function sanguosha:turn/schedule_next',
    ])
    put('turn/advance',[
        'scoreboard players add #next_order sgs_ctx 1',
        f'execute if score #next_order sgs_ctx >= {C} sgs_count run scoreboard players set #next_order sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order = #next_order sgs_ctx run scoreboard players operation #next_seat sgs_ctx = @s sgs_seat',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order = #next_order sgs_ctx run scoreboard players set #chosen sgs_ctx 1',
    ])
    put('turn/schedule_next',[
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/begin"',
        'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get #next_seat sgs_ctx',
        f'scoreboard players add {C} sgs_round 1',
        'function sanguosha:queue/copy',
    ])
    put('turn/dead_advance',[
        f'$execute if data entity {C} data.sgs.queue[{{fn:"sanguosha:turn/next",actor:$(target)}}] run return 0',
        'data modify storage sanguosha:runtime after_death set value '+js(FRAME),
        'data modify storage sanguosha:runtime after_death.fn set value "sanguosha:turn/next"',
        '$data modify storage sanguosha:runtime after_death.actor set value $(target)',
        f'data modify entity {C} data.sgs.queue append from storage sanguosha:runtime after_death',
        f'scoreboard players set {C} sgs_phase 6',
    ])


if __name__=='__main__':build()
