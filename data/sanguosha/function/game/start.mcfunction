function sanguosha:game/init_table
function sanguosha:system/context
scoreboard players set #start_ok sgs_ctx 1
execute if score @s sgs_mode matches 2 unless score @s ct_joined matches 3 run scoreboard players set #start_ok sgs_ctx 0
execute if score @s sgs_mode matches 0 unless score @s ct_joined matches 5..8 run scoreboard players set #start_ok sgs_ctx 0
execute if score @s sgs_mode matches 1 unless score @s ct_joined matches 2 run function sanguosha:game/check_team_count
# 原中文：["[三国杀] 身份局需要5～8人；团战需要2、4、6或8人；斗地主需要3人。请调整人数或游戏设置。"]
execute unless score #start_ok sgs_ctx matches 1 run tellraw @a[tag=ct.start_actor,limit=1] {"translate":"fimel_card.game.24.sanguosha.game.start.text_001","fallback":"[三国杀] 身份局需要5～8人；团战需要2、4、6或8人；斗地主需要3人。请调整人数或游戏设置。",color:"red"}
execute unless score #start_ok sgs_ctx matches 1 run return fail
scoreboard players set #online sgs_ctx 0
scoreboard players set #blocked sgs_ctx 0
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx run scoreboard players add #online sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.0 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.1 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.2 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.3 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.4 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.5 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.6 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.7 * run scoreboard players set #blocked sgs_ctx 1
execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.8 * run scoreboard players set #blocked sgs_ctx 1
execute unless score #online sgs_ctx = @s ct_joined run return fail
# 原中文：["[三国杀] 请所有玩家先腾空快捷栏，保留主物品栏中的普通物品即可。"]
execute if score #blocked sgs_ctx matches 1 run tellraw @a[tag=ct.start_actor,limit=1] {"translate":"fimel_card.game.24.sanguosha.game.start.text_002","fallback":"[三国杀] 请所有玩家先腾空快捷栏，保留主物品栏中的普通物品即可。",color:"red"}
execute if score #blocked sgs_ctx matches 1 run return fail
execute as @e[type=minecraft:marker,tag=sgs.board] run kill @s
data modify entity @s data.sgs set value {deck:[],discard:[],processing:[],queue:[],suspended:{},attacks:{},market:[],hero_pool:[],draft:{}}
data modify storage sanguosha:shuffle pool set from storage sanguosha:catalog cards
function sanguosha:deck/shuffle
data modify entity @s data.sgs.deck set from storage sanguosha:shuffle output
data modify entity @s data.sgs.hero_pool set from storage sanguosha:catalog heroes
scoreboard players set @s sgs_state 2
scoreboard players set @s sgs_phase 0
scoreboard players set @s sgs_setup 1
scoreboard players set @s sgs_turn 0
scoreboard players set @s sgs_wait 0
scoreboard players set @s sgs_win 0
scoreboard players set @s sgs_seq 0
scoreboard players set @s sgs_finish 0
scoreboard players set @s sgs_clock 0
scoreboard players set @s sgs_direction 1
scoreboard players operation @s sgs_count = @s ct_joined
scoreboard players set #join_order sgs_ctx 0
execute as @a[tag=ct.player,scores={ct_seat=1}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
execute as @a[tag=ct.player,scores={ct_seat=2}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
execute as @a[tag=ct.player,scores={ct_seat=3}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
execute as @a[tag=ct.player,scores={ct_seat=4}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
execute as @a[tag=ct.player,scores={ct_seat=5}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
execute as @a[tag=ct.player,scores={ct_seat=6}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
execute as @a[tag=ct.player,scores={ct_seat=7}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
execute as @a[tag=ct.player,scores={ct_seat=8}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join
function sanguosha:system/context
execute if score @s sgs_mode matches 0 run function sanguosha:setup/identities
execute if score @s sgs_mode matches 1 run function sanguosha:setup/teams
execute if score @s sgs_mode matches 1 if score @s sgs_count matches 6 run function sanguosha:team/draft_start
execute if score @s sgs_mode matches 2 run function sanguosha:ddz/setup
execute unless score @s sgs_mode matches 1 unless score @s sgs_mode matches 2 run function sanguosha:setup/hero_next
execute if score @s sgs_mode matches 1 unless score @s sgs_count matches 6 run function sanguosha:setup/hero_next
scoreboard players set @s ct_start 1
function sanguosha:system/bump
# 原中文：["[三国杀] 请先选将。手牌可直接使用快捷栏；出牌与弃牌会按当前阶段核验。"]
tellraw @a[tag=sgs.audience] {"translate":"fimel_card.game.24.sanguosha.game.start.text_003","fallback":"[三国杀] 请先选将。手牌可直接使用快捷栏；出牌与弃牌会按当前阶段核验。","color":"gold"}
