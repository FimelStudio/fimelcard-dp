"""六人主帅／双先锋：冻结换座、16将选取、布阵及行动单元交替。

保留本项目指定的25将和标准＋军争牌组，不将其称作官方比赛牌表。
"""
from sanguosha_codegen import *
from build_sanguosha_cards import prompt


def build():
    put('team/load',[
        *[f'scoreboard objectives add {n} dummy' for n in ('sgs_oldorder','sgs_neworder','sgs_newseat','sgs_place','sgs_unit_team')],
    ])
    put('team/draft_start',[
        'function sanguosha:team/reseat',
        f'execute if score {C} sgs_heromode matches 1 run return run function sanguosha:team/free_start',
        f'scoreboard players set {C} sgs_draftleft 1',
        f'data modify entity {C} data.sgs.draft set value {{available:[],red:[],blue:[]}}',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        f'execute as {B} if score @s sgs_team matches 1 if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        *prompt('draft_side','红方主帅选择先选武将的一方。确定后，随机亮出16名武将，按1—2—2—…—1轮流选取。','team/draft_side_chosen','team/draft_side_chosen',actor='$(actor)'),
    ])
    put('team/free_start',[
        f'execute as {B} if score @s sgs_team matches 1 if score @s sgs_leader matches 1 run scoreboard players operation {C} sgs_turn = @s sgs_seat',
        tell('本局采用自选武将：各玩家依次从所有未选武将中选择，选完后由蓝方主帅选择先手方。'),
        'function sanguosha:setup/hero_next',
    ])
    # Freeze both sides before changing any seat values; no sequential lookup
    # may match a player who has already moved into another player's old seat.
    put('team/reseat',[
        f'data modify entity {C} data.sgs.seat_slots set value []',
        *[f'execute as {B} if score @s sgs_order matches {i} run function sanguosha:team/freeze_slot' for i in range(6)],
        'scoreboard players set #new_order sgs_ctx 0',
        *[f'execute as {B} if score @s sgs_team matches {team} if score @s sgs_oldorder matches {i} run function sanguosha:team/plan_seat' for team in (1,2) for i in range(6)],
        f'execute as {B} run function sanguosha:team/apply_seat',
        f'execute as {U} at @s run function cardtable:seat/mount',
    ])
    put('team/freeze_slot',[
        'scoreboard players operation @s sgs_oldorder = @s sgs_order',
        'execute store result storage sanguosha:runtime frozen.seat int 1 run scoreboard players get @s sgs_seat',
        f'data modify entity {C} data.sgs.seat_slots append from storage sanguosha:runtime frozen',
    ])
    put('team/plan_seat',[
        'scoreboard players operation @s sgs_neworder = #new_order sgs_ctx',
        'execute store result storage sanguosha:runtime frozen.index int 1 run scoreboard players get #new_order sgs_ctx',
        'function sanguosha:team/plan_slot with storage sanguosha:runtime frozen',
        'scoreboard players add #new_order sgs_ctx 1',
    ])
    put('team/plan_slot',[
        f'$execute store result score @s sgs_newseat run data get entity {C} data.sgs.seat_slots[$(index)].seat',
    ])
    put('team/apply_seat',[
        'scoreboard players operation @s sgs_order = @s sgs_neworder',
        'scoreboard players operation @s sgs_seat = @s sgs_newseat',
        'scoreboard players set @s sgs_leader 0',
        'execute if score @s sgs_order matches 1 run scoreboard players set @s sgs_leader 1',
        'execute if score @s sgs_order matches 4 run scoreboard players set @s sgs_leader 1',
        'data modify storage sanguosha:runtime move.uuid set from entity @s data.sgs.uuid',
        'execute store result storage sanguosha:runtime move.seat int 1 run scoreboard players get @s sgs_seat',
        'execute store result storage sanguosha:runtime move.order int 1 run scoreboard players get @s sgs_order',
        'function sanguosha:team/move_player with storage sanguosha:runtime move',
    ])
    put('team/move_player',[
        f'$execute as {U} if data entity @s {{UUID:$(uuid)}} run scoreboard players set @s ct_seat $(seat)',
        f'$execute as {U} if data entity @s {{UUID:$(uuid)}} run scoreboard players set @s sgs_seat $(seat)',
        f'$execute as {U} if data entity @s {{UUID:$(uuid)}} run scoreboard players set @s sgs_order $(order)',
    ])
    put('team/draft_side_chosen',[
        f'scoreboard players set {C} sgs_draftteam 1',
        f'execute if data storage sanguosha:runtime frame{{offered_card:2}} run scoreboard players set {C} sgs_draftteam 2',
        f'data modify storage sanguosha:shuffle pool set from entity {C} data.sgs.hero_pool','function sanguosha:deck/shuffle',
        *[f'data modify entity {C} data.sgs.draft.available append from storage sanguosha:shuffle output[{i}]' for i in range(16)],
        'function sanguosha:team/draft_offer',
    ])
    put('team/draft_offer',[
        f'execute unless data entity {C} data.sgs.draft.available[0] run return run function sanguosha:team/place_start',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        f'scoreboard players operation #draft_team sgs_ctx = {C} sgs_draftteam',
        f'execute as {B} if score @s sgs_team = #draft_team sgs_ctx if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        f'data modify storage sanguosha:runtime frame.choices set from entity {C} data.sgs.draft.available',
        *prompt('draft_pick','主帅选择一名武将加入本队备选池。已选武将公开，两队各得到8名候选武将。','team/draft_pick','team/draft_pick_first',actor='$(actor)'),
    ])
    put('team/draft_pick_first',[
        'data modify storage sanguosha:runtime frame.offered_card set from storage sanguosha:runtime frame.choices[0].id',
        'function sanguosha:team/draft_pick with storage sanguosha:runtime frame',
    ])
    put('team/draft_pick',[
        f'$execute unless data entity {C} data.sgs.draft.available[{{id:$(offered_card)}}] run return 0',
        f'$execute if score {C} sgs_draftteam matches 1 run data modify entity {C} data.sgs.draft.red append from entity {C} data.sgs.draft.available[{{id:$(offered_card)}}]',
        f'$execute if score {C} sgs_draftteam matches 2 run data modify entity {C} data.sgs.draft.blue append from entity {C} data.sgs.draft.available[{{id:$(offered_card)}}]',
        f'$tellraw {U} [{{text:"[三国杀·选将] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 选取 ",color:"yellow"}},{{nbt:"data.sgs.draft.available[{{id:$(offered_card)}}].name",entity:"{C}"}}]',
        f'$data remove entity {C} data.sgs.draft.available[{{id:$(offered_card)}}]',
        f'scoreboard players remove {C} sgs_draftleft 1',
        f'execute if score {C} sgs_draftleft matches ..0 run function sanguosha:team/draft_switch',
        'function sanguosha:team/draft_offer',
    ])
    put('team/draft_switch',[
        f'scoreboard players operation #draft_team sgs_ctx = {C} sgs_draftteam',
        f'execute if score #draft_team sgs_ctx matches 1 run scoreboard players set {C} sgs_draftteam 2',
        f'execute if score #draft_team sgs_ctx matches 2 run scoreboard players set {C} sgs_draftteam 1',
        f'scoreboard players set {C} sgs_draftleft 2',
    ])
    put('team/place_start',[
        f'scoreboard players set {C} sgs_place 0','function sanguosha:team/place_offer',
    ])
    put('team/place_next',[
        f'scoreboard players add {C} sgs_place 1','function sanguosha:team/place_offer',
    ])
    put('team/place_offer',[
        f'execute if score {C} sgs_place matches 6.. run return run function sanguosha:team/ask_start',
        'scoreboard players set #place_order sgs_ctx 0',
        *[f'execute if score {C} sgs_place matches {i} run scoreboard players set #place_order sgs_ctx {order}' for i,order in enumerate((1,0,2,4,3,5))],
        'scoreboard players set #place_team sgs_ctx 1',
        'execute if score #place_order sgs_ctx matches 3.. run scoreboard players set #place_team sgs_ctx 2',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        f'execute as {B} if score @s sgs_order = #place_order sgs_ctx store result storage sanguosha:runtime frame.place_seat int 1 run scoreboard players get @s sgs_seat',
        f'execute as {B} if score @s sgs_team = #place_team sgs_ctx if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        f'execute if score #place_team sgs_ctx matches 1 run data modify storage sanguosha:runtime frame.choices set from entity {C} data.sgs.draft.red',
        f'execute if score #place_team sgs_ctx matches 2 run data modify storage sanguosha:runtime frame.choices set from entity {C} data.sgs.draft.blue',
        *prompt('team_place','主帅布阵：依次为本方主帅、第一先锋、第二先锋选将。主帅额外增加1点体力上限。','team/place_chosen','team/place_first',actor='$(actor)'),
    ])
    put('team/place_first',[
        'data modify storage sanguosha:runtime frame.offered_card set from storage sanguosha:runtime frame.choices[0].id',
        'function sanguosha:team/place_chosen with storage sanguosha:runtime frame',
    ])
    put('team/place_chosen',[
        '$data modify storage sanguosha:runtime frame.actor set value $(place_seat)',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        f'$data modify entity {A} data.sgs.hero set from storage sanguosha:catalog heroes[{{id:$(offered_card)}}]',
        f'$scoreboard players set {A} sgs_hero $(offered_card)',
        f'$execute if score {A} sgs_team matches 1 run data remove entity {C} data.sgs.draft.red[{{id:$(offered_card)}}]',
        f'$execute if score {A} sgs_team matches 2 run data remove entity {C} data.sgs.draft.blue[{{id:$(offered_card)}}]',
        f'$data remove entity {C} data.sgs.hero_pool[{{id:$(offered_card)}}]',
        'function sanguosha:setup/apply_hero','function sanguosha:team/place_next',
    ])
    put('team/ask_start',[
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        f'execute as {B} if score @s sgs_team matches 2 if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        *prompt('team_start','蓝方主帅选择先手方。先手方的第一个行动单元必须是主帅，此时尚未发起始手牌。','team/start_chosen','team/start_chosen',actor='$(actor)'),
    ])
    put('team/start_chosen',[
        f'scoreboard players set {C} sgs_unit_team 1',
        f'execute if data storage sanguosha:runtime frame{{offered_card:2}} run scoreboard players set {C} sgs_unit_team 2',
        f'scoreboard players operation #unit_team sgs_ctx = {C} sgs_unit_team',
        f'execute as {B} if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_leader matches 1 run scoreboard players operation {C} sgs_turn = @s sgs_seat',
        f'data modify entity {C} data.sgs.unit_remaining set value []',
        'function sanguosha:setup/deal',
    ])
    put('team/next_unit',[
        f'scoreboard players set {A} sgs_acted 1',
        f'execute if data entity {C} data.sgs.unit_remaining[0] run return run function sanguosha:team/continue_unit',
        'function sanguosha:team/change_team',
    ])
    put('team/continue_unit',[
        f'execute unless data entity {C} data.sgs.unit_remaining[0] run return run function sanguosha:team/change_team',
        f'execute store result score #unit_next sgs_ctx run data get entity {C} data.sgs.unit_remaining[0]',
        f'data remove entity {C} data.sgs.unit_remaining[0]',
        'scoreboard players set #unit_valid sgs_ctx 0',
        f'execute as {B} if score @s sgs_seat = #unit_next sgs_ctx if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players set #unit_valid sgs_ctx 1',
        'execute unless score #unit_valid sgs_ctx matches 1 run return run function sanguosha:team/continue_unit',
        'function sanguosha:team/enqueue_turn',
    ])
    put('team/change_team',[
        f'scoreboard players operation #unit_old sgs_ctx = {C} sgs_unit_team',
        f'execute if score #unit_old sgs_ctx matches 1 run scoreboard players set {C} sgs_unit_team 2',
        f'execute if score #unit_old sgs_ctx matches 2 run scoreboard players set {C} sgs_unit_team 1',
        'scoreboard players set #unacted sgs_ctx 0',
        f'execute as {B} if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players add #unacted sgs_ctx 1',
        'execute if score #unacted sgs_ctx matches 0 run function sanguosha:team/new_round',
        'function sanguosha:team/offer_unit',
    ])
    put('team/new_round',[
        f'scoreboard players set {B} sgs_acted 0',
        f'scoreboard players add {C} sgs_round 1',
        tell('双方存活角色均已行动，重置行动标记，开始下一轮。'),
    ])
    put('team/offer_unit',[
        f'scoreboard players operation #unit_team sgs_ctx = {C} sgs_unit_team',
        'scoreboard players set #available sgs_ctx 0',
        f'execute as {B} if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players add #available sgs_ctx 1',
        'execute if score #available sgs_ctx matches 0 run return run function sanguosha:team/change_team',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        f'execute as {B} if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat',
        *prompt('team_unit','主帅指定本方未行动角色：选主帅执行一个回合；选先锋则先执行该先锋、再执行另一名未行动先锋。','engine/noop','engine/noop',actor='$(actor)'),
        'function sanguosha:system/bump',
    ])
    put('team/choose_unit',[
        f'scoreboard players operation #unit_team sgs_ctx = {C} sgs_unit_team',
        'scoreboard players set #unit_valid sgs_ctx 0',
        f'$execute as {B} if score @s sgs_seat matches $(seat) if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players set #unit_valid sgs_ctx 1',
        'execute unless score #unit_valid sgs_ctx matches 1 run return run '+msg('请选择本方尚未行动且仍存活的角色。','red'),
        f'data modify entity {C} data.sgs.unit_remaining set value []',
        f'$data modify entity {C} data.sgs.unit_remaining append value $(seat)',
        '$scoreboard players set #unit_first sgs_ctx $(seat)',
        'scoreboard players set #unit_leader sgs_ctx 0',
        f'execute as {B} if score @s sgs_seat = #unit_first sgs_ctx if score @s sgs_leader matches 1 run scoreboard players set #unit_leader sgs_ctx 1',
        f'execute if score #unit_leader sgs_ctx matches 0 as {B} if score @s sgs_team = #unit_team sgs_ctx unless score @s sgs_seat = #unit_first sgs_ctx if score @s sgs_leader matches 0 if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run function sanguosha:team/append_vanguard',
        'function sanguosha:prompt/close','function sanguosha:team/continue_unit',
    ])
    put('team/append_vanguard',[
        'execute store result storage sanguosha:runtime unit_seat int 1 run scoreboard players get @s sgs_seat',
        f'data modify entity {C} data.sgs.unit_remaining append from storage sanguosha:runtime unit_seat',
    ])
    put('team/enqueue_turn',[
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/begin"',
        'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get #unit_next sgs_ctx',
        'function sanguosha:queue/copy','function sanguosha:system/bump',
    ])


if __name__=='__main__':build()
