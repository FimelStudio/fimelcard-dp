"""伤害、连环传导、濒死救援、阵亡与阵营胜负。"""
from sanguosha_codegen import *
from build_sanguosha_cards import prompt


def build():
    put('health/heal',[
        'execute unless score @s sgs_alive matches 1 run return 0',
        '$scoreboard players add @s sgs_hp $(n)',
        'scoreboard players operation @s sgs_hp < @s sgs_maxhp',
        'execute if score @s sgs_hp matches 1.. run scoreboard players set @s sgs_dying 0',
        'function sanguosha:system/dirty',
        'function sanguosha:feedback/heal',
    ])
    put('health/lose',[
        f'$scoreboard players remove {T} sgs_hp $(amount)',
        'data modify storage sanguosha:runtime frame.source set value 0',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:dying/check"',
        'function sanguosha:queue/copy',
        'function sanguosha:system/bump',
    ])
    put('damage/start',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        '$scoreboard players set #damage sgs_ctx $(amount)',
        '$scoreboard players set #ignore_armor sgs_ctx $(ignore_armor)',
        '$scoreboard players set #chain_damage sgs_ctx $(chain_damage)',
        f'execute if score #chain_damage sgs_ctx matches 0 if score {S} sgs_luoyi matches 1 if data storage sanguosha:runtime frame{{kind:1}} run scoreboard players add #damage sgs_ctx 1',
        *[f'execute if score #chain_damage sgs_ctx matches 0 if score {S} sgs_luoyi matches 1 if data storage sanguosha:runtime frame{{kind:{kind}}} run scoreboard players add #damage sgs_ctx 1' for kind in (5,6,7)],
        f'execute if score #chain_damage sgs_ctx matches 0 unless data entity {T} data.sgs.hand[0] if data entity {S} data.sgs.equipment.weapon{{key:"guding_blade"}} if data storage sanguosha:runtime frame{{prompt_kind:"jink"}} run scoreboard players add #damage sgs_ctx 1',
        f'execute if score #ignore_armor sgs_ctx matches 0 if data storage sanguosha:runtime frame{{element:"fire"}} if data entity {T} data.sgs.equipment.armor{{key:"vine"}} run scoreboard players add #damage sgs_ctx 1',
        f'execute if score #ignore_armor sgs_ctx matches 0 if data entity {T} data.sgs.equipment.armor{{key:"silver_lion"}} if score #damage sgs_ctx matches 2.. run scoreboard players set #damage sgs_ctx 1',
        'execute if score #damage sgs_ctx matches ..0 run return 0',
        'execute store result storage sanguosha:runtime frame.amount int 1 run scoreboard players get #damage sgs_ctx',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/apply"',
        'function sanguosha:queue/copy',
        'function sanguosha:hooks/before_damage with storage sanguosha:runtime frame',
    ])
    put('damage/apply',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        '$scoreboard players set #damage sgs_ctx $(amount)',
        f'scoreboard players operation {T} sgs_hp -= #damage sgs_ctx',
        'function sanguosha:feedback/damage with storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/after"',
        'function sanguosha:queue/copy',
        f'execute if score {T} sgs_hp matches ..0 run function sanguosha:dying/check with storage sanguosha:runtime frame',
        'function sanguosha:system/bump',
    ])
    put('damage/after',[
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/chain"',
        'function sanguosha:queue/copy',
        f'execute if score {T} sgs_alive matches 1 run function sanguosha:hooks/damaged with storage sanguosha:runtime frame',
    ])
    put('damage/chain',[
        '$execute if predicate {condition:"minecraft:value_check",value:$(chain_damage),range:1} run return 0',
        'execute if data storage sanguosha:runtime frame{element:"normal"} run return 0',
        f'execute unless score {T} sgs_chain matches 1 run return 0',
        f'scoreboard players set {T} sgs_chain 0',
        'data modify storage sanguosha:runtime chain set from storage sanguosha:runtime frame',
        'data modify storage sanguosha:runtime chain.fn set value "sanguosha:damage/chain_one"',
        'data modify storage sanguosha:runtime chain.chain_damage set value 1',
        'data modify storage sanguosha:runtime chain.ignore_armor set value 0',
        f'scoreboard players operation #chain_start sgs_ctx = {T} sgs_order',
        f'scoreboard players operation #chain_scan sgs_ctx = {C} sgs_count',
        'function sanguosha:damage/chain_loop',
        'function sanguosha:system/dirty',
    ])
    put('damage/chain_loop',[
        'execute if score #chain_scan sgs_ctx matches ..0 run return 0',
        'scoreboard players remove #chain_scan sgs_ctx 1',
        'scoreboard players operation #chain_order sgs_ctx = #chain_start sgs_ctx',
        'scoreboard players operation #chain_order sgs_ctx += #chain_scan sgs_ctx',
        f'scoreboard players operation #chain_order sgs_ctx %= {C} sgs_count',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_chain matches 1 if score @s sgs_order = #chain_order sgs_ctx run function sanguosha:damage/chain_enqueue',
        'function sanguosha:damage/chain_loop',
    ])
    put('damage/chain_enqueue',[
        'execute store result storage sanguosha:runtime chain.actor int 1 run scoreboard players get @s sgs_seat',
        'execute store result storage sanguosha:runtime chain.target int 1 run scoreboard players get @s sgs_seat',
        f'data modify entity {C} data.sgs.queue prepend from storage sanguosha:runtime chain',
    ])
    put('damage/chain_one',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        f'scoreboard players set {T} sgs_chain 0',
        'function sanguosha:damage/start with storage sanguosha:runtime frame',
    ])
    put('dying/check',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        f'execute if score {T} sgs_hp matches 1.. run return 0',
        f'scoreboard players set {T} sgs_dying 1',
        'function sanguosha:feedback/dying',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:dying/seek"',
        'data modify storage sanguosha:runtime frame.cursor set value 0',
        f'execute as {B} if score @s sgs_seat = {C} sgs_turn store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get @s sgs_order',
        'data modify storage sanguosha:runtime frame.checked set value 0',
        'function sanguosha:queue/copy',
    ])
    put('dying/seek',[
        f'execute if score {T} sgs_hp matches 1.. run return run scoreboard players set {T} sgs_dying 0',
        '$scoreboard players set #checked sgs_ctx $(checked)',
        f'execute if score #checked sgs_ctx >= {C} sgs_count run return run function sanguosha:death/resolve with storage sanguosha:runtime frame',
        'scoreboard players set #rescuer sgs_ctx 0',
        f'$execute as {B} if score @s sgs_alive matches 1 if score @s sgs_order matches $(cursor) run function sanguosha:dying/candidate',
        'execute if score #rescuer sgs_ctx matches 1.. run return run function sanguosha:dying/ask with storage sanguosha:runtime frame',
        'function sanguosha:dying/advance with storage sanguosha:runtime frame',
    ])
    put('dying/candidate',[
        'execute if data entity @s data.sgs.hand[{key:"peach"}] run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat',
        f'execute if score @s sgs_seat = {T} sgs_seat if data entity @s data.sgs.hand[{{key:"analeptic"}}] run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat',
        f'execute if score @s sgs_hero matches 23 unless score @s sgs_seat = {C} sgs_turn if data entity @s data.sgs.hand[{{red:1}}] run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat',
        *[f'execute if score @s sgs_hero matches 23 unless score @s sgs_seat = {C} sgs_turn if data entity @s data.sgs.equipment.{slot}{{red:1}} run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat' for slot in ('weapon','armor','offhorse','defhorse')],
    ])
    put('dying/ask',[
        'data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame',
        'execute store result storage sanguosha:runtime prompt.actor int 1 run scoreboard players get #rescuer sgs_ctx',
        'data modify storage sanguosha:runtime prompt merge value '+js({'prompt_kind':'rescue','prompt_text':{'text':'有人濒死：使用桃救援；若是自己濒死也可用酒。可以放弃本次救援。','color':'red'},'accept':'sanguosha:dying/healed','reject':'sanguosha:dying/advance'}),
        'function sanguosha:prompt/open',
    ])
    put('dying/advance',[
        '$scoreboard players set #cursor sgs_ctx $(cursor)','$scoreboard players set #checked sgs_ctx $(checked)',
        'scoreboard players add #cursor sgs_ctx 1','scoreboard players add #checked sgs_ctx 1',
        f'execute if score #cursor sgs_ctx >= {C} sgs_count run scoreboard players set #cursor sgs_ctx 0',
        'execute store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get #cursor sgs_ctx',
        'execute store result storage sanguosha:runtime frame.checked int 1 run scoreboard players get #checked sgs_ctx',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:dying/seek"',
        'function sanguosha:queue/copy',
    ])
    put('dying/healed',[
        'scoreboard players set #heal sgs_ctx 1',
        f'execute if score {C} sgs_mode matches 0 if score {T} sgs_role matches 1 if score {T} sgs_hero matches 15 unless score {A} sgs_seat = {T} sgs_seat if data entity {A} data.sgs.kingdom{{key:"wu"}} run scoreboard players set #heal sgs_ctx 2',
        'execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #heal sgs_ctx',
        f'execute as {T} run function sanguosha:health/heal with storage sanguosha:runtime heal',
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:dying/seek"',
        'function sanguosha:queue/copy',
    ])
    put('death/resolve',[
        f'execute unless score {T} sgs_alive matches 1 run return 0',
        f'scoreboard players set {T} sgs_alive 0',f'scoreboard players set {T} sgs_dying 0',
        'function sanguosha:feedback/death with storage sanguosha:runtime frame',
        f'execute as {T} run function sanguosha:death/discard_all',
        f'scoreboard players operation #dead_seat sgs_ctx = {T} sgs_seat',
        f'execute as {U} if score @s sgs_seat = #dead_seat sgs_ctx run function sanguosha:death/player',
        'function sanguosha:game/check_win',
        f'execute unless score {C} sgs_state matches 2 run return 0',
        'function sanguosha:death/reward with storage sanguosha:runtime frame',
        f'execute if score {T} sgs_seat = {C} sgs_turn run function sanguosha:turn/dead_advance with storage sanguosha:runtime frame',
        'function sanguosha:system/bump',
    ])
    put('death/discard_all',[
        f'data modify entity {C} data.sgs.discard append from entity @s data.sgs.hand[]',
        f'data modify entity {C} data.sgs.discard append from entity @s data.sgs.judges[]',
        *[f'execute if data entity @s data.sgs.equipment.{slot}.id run data modify entity {C} data.sgs.discard append from entity @s data.sgs.equipment.{slot}' for slot in ('weapon','armor','offhorse','defhorse')],
        'data modify entity @s data.sgs.hand set value []',
        'data modify entity @s data.sgs.judges set value []',
        'data modify entity @s data.sgs.equipment set value {}',
    ])
    put('death/player',[
        'clear @s *[minecraft:custom_data~{sanguosha:{}}]',
        'scoreboard players set @s sgs_alive 0',
        'dialog clear @s',
        'scoreboard players reset @s sgs_nonce',
        *[f'scoreboard players set @s {key} 0' for key in ('sgs_ui','sgs_cast','sgs_headmode','sgs_aim','sgs_aimttl','sgs_pick','sgs_selected')],
        # Keep the association for public spectator information; the session
        # checker counts only the UUIDs of living participant markers.
    ])
    put('death/reward',[
        f'execute unless score {S} sgs_alive matches 1 run return 0',
        f'execute if score {S} sgs_seat = {T} sgs_seat run return 0',
        f'execute if score {C} sgs_mode matches 0 if score {T} sgs_role matches 3 as {S} run function sanguosha:deck/draw {{n:3}}',
        f'execute if score {C} sgs_mode matches 0 if score {T} sgs_role matches 2 if score {S} sgs_role matches 1 as {S} run function sanguosha:death/lord_penalty',
        f'execute if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 unless score {T} sgs_leader matches 1 as {S} run function sanguosha:deck/draw {{n:2}}',
    ])
    put('death/lord_penalty',[
        f'data modify entity {C} data.sgs.discard append from entity @s data.sgs.hand[]',
        'data modify entity @s data.sgs.hand set value []',
        *[f'execute if data entity @s data.sgs.equipment.{slot}.id run function sanguosha:equipment/remove {{slot:"{slot}",to:0}}' for slot in ('weapon','armor','offhorse','defhorse')],
        tell('主公击杀忠臣，弃置其全部手牌和装备。','red'),
    ])
    put('game/check_win',[
        f'execute unless score {C} sgs_state matches 2 run return 0',
        *[f'scoreboard players set #{name} sgs_ctx 0' for name in ('living','lord','rebels','renegades','red','blue','red_leader','blue_leader')],
        f'execute as {B} if score @s sgs_alive matches 1 run function sanguosha:game/count_living',
        f'execute if score {C} sgs_mode matches 0 run return run function sanguosha:game/win_identity',
        f'execute if score {C} sgs_count matches 6 run return run function sanguosha:game/win_commanders',
        f'execute if score #red sgs_ctx matches 0 run scoreboard players set {C} sgs_win 2',
        f'execute if score #blue sgs_ctx matches 0 run scoreboard players set {C} sgs_win 1',
        f'execute if score {C} sgs_win matches 1.. run function sanguosha:game/victory',
    ])
    put('game/count_living',[
        'scoreboard players add #living sgs_ctx 1',
        *[f'execute if score @s sgs_role matches {role} run scoreboard players add #{name} sgs_ctx 1' for role,name in ((1,'lord'),(3,'rebels'),(4,'renegades'))],
        *[f'execute if score @s sgs_team matches {team} run scoreboard players add #{name} sgs_ctx 1' for team,name in ((1,'red'),(2,'blue'))],
        *[f'execute if score @s sgs_team matches {team} if score @s sgs_leader matches 1 run scoreboard players add #{name}_leader sgs_ctx 1' for team,name in ((1,'red'),(2,'blue'))],
    ])
    put('game/win_identity',[
        f'execute if score #lord sgs_ctx matches 1 if score #rebels sgs_ctx matches 0 if score #renegades sgs_ctx matches 0 run scoreboard players set {C} sgs_win 4',
        f'execute if score #lord sgs_ctx matches 0 run scoreboard players set {C} sgs_win 3',
        f'execute if score #lord sgs_ctx matches 0 if score #living sgs_ctx matches 1 if score #renegades sgs_ctx matches 1 run scoreboard players set {C} sgs_win 5',
        f'execute if score {C} sgs_win matches 1.. run function sanguosha:game/victory',
    ])
    put('game/win_commanders',[
        f'execute if score #red_leader sgs_ctx matches 0 run scoreboard players set {C} sgs_win 2',
        f'execute if score #blue_leader sgs_ctx matches 0 run scoreboard players set {C} sgs_win 1',
        f'execute if score {C} sgs_win matches 1.. run function sanguosha:game/victory',
    ])


if __name__=='__main__':build()
