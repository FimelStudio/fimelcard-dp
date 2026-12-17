function abraca:public/reset
function abraca:settings/init
execute if score @s ct_joined > @s ct_capacity run return fail
# 原中文：["[出包魔法师] ","需要2至5名玩家入座；五人局请使用八座桌。"]
execute unless score @s ct_joined matches 2..5 run tellraw @a[tag=ct.start_actor,limit=1] [{"translate":"fimel_card.game.04.abraca.game.start.text_003","fallback":"[出包魔法师] ",color:'dark_purple'},{"translate":"fimel_card.game.04.abraca.game.start.text_001","fallback":"需要2至5名玩家入座；五人局请使用八座桌。",color:'yellow'}]
execute unless score @s ct_joined matches 2..5 run return fail
scoreboard players operation #ctx ab_ctx = @s ct_id
scoreboard players set #cast_blocked ab_ctx 0
execute as @a[tag=ct.player] if score @s ct_id = #ctx ab_ctx run function abraca:game/check_cast_slots
# 原中文：["[出包魔法师] ","开始前请所有玩家清空快捷栏全部9格，用于放置施法牌和结束回合染料。"]
execute if score #cast_blocked ab_ctx matches 1 run tellraw @a[tag=ct.start_actor,limit=1] [{"translate":"fimel_card.game.04.abraca.game.start.text_003","fallback":"[出包魔法师] ",color:'dark_purple'},{"translate":"fimel_card.game.04.abraca.game.start.text_002","fallback":"开始前请所有玩家清空快捷栏全部9格，用于放置施法牌和结束回合染料。",color:'yellow'}]
execute if score #cast_blocked ab_ctx matches 1 run return fail
# 上一局留下的最终生命面板只展示到下一局开始。
execute as @e[type=minecraft:text_display,tag=ab.final_info] if score @s ab_id = #ctx ab_ctx run kill @s
tag @s add ab.controller
scoreboard players operation @s ab_id = @s ct_id
scoreboard players set @s ab_state 1
scoreboard players set @s ab_round 1
scoreboard players set @s ab_phase 0
scoreboard players set @s ab_timer 0
scoreboard players set @s ab_deal 0
scoreboard players set @s ab_scan 0
# 从0开始，由turn/begin扫描到本桌第一位实际入座的玩家。
scoreboard players set @s ab_turn 0
scoreboard players set @s ab_deck_count 0
scoreboard players set @s ab_play_1 0
scoreboard players set @s ab_play_2 0
scoreboard players set @s ab_play_3 0
scoreboard players set @s ab_play_4 0
scoreboard players set @s ab_play_5 0
scoreboard players set @s ab_play_6 0
scoreboard players set @s ab_play_7 0
scoreboard players set @s ab_play_8 0
execute as @a[tag=ct.player] if score @s ct_id = #ctx ab_ctx run tag @s add ab.player
execute as @a[tag=ab.player] if score @s ct_id = #ctx ab_ctx run scoreboard players operation @s ab_id = @s ct_id
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run scoreboard players operation @s ab_seat = @s ct_seat
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run scoreboard players set @s ab_hp 6
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run scoreboard players set @s ab_score 0
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run scoreboard players set @s ab_secret 0
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run scoreboard players set @s ab_owl 0
# 随机抽取实际入座者作为首位施法者；回合扫描会从其前一座推进到该玩家。
tag @a[tag=ab.first_pool] remove ab.first_pool
tag @a[tag=ab.first_turn] remove ab.first_turn
execute as @a[tag=ab.player] if score @s ab_id = #ctx ab_ctx run tag @s add ab.first_pool
tag @a[tag=ab.first_pool,sort=random,limit=1] add ab.first_turn
scoreboard players operation @s ab_turn = @a[tag=ab.first_turn,limit=1] ab_seat
scoreboard players remove @s ab_turn 1
execute if score @s ab_turn matches ..0 run scoreboard players set @s ab_turn 8
tag @a[tag=ab.first_pool] remove ab.first_pool
tag @a[tag=ab.first_turn] remove ab.first_turn
function abraca:deck/create
function abraca:deck/create_secret
execute store result storage abraca:debug id int 1 run scoreboard players get @s ab_id
execute store result storage abraca:debug players int 1 run scoreboard players get @s ct_joined
function abraca:debug/log_start with storage abraca:debug
scoreboard players set @s ct_start 1
function abraca:deal/start
