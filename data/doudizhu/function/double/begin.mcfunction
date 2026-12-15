execute unless score @s dd_double matches 1 run return 0
execute unless score @s dd_mode matches 0 run return 0
execute unless score @s dd_humans matches 3 run return 0
execute if score @s dd_lane matches 1..2 run return 0
scoreboard players operation #ctx dd_ctx = @s dd_id
function doudizhu:player/audience
scoreboard players add #double_serial dd_ctx 1
execute unless score #double_serial dd_ctx matches 1..10000000 run scoreboard players set #double_serial dd_ctx 1
scoreboard players operation @s dd_depoch = #double_serial dd_ctx
scoreboard players operation @e[tag=dd.actors] dd_depoch = @s dd_depoch
scoreboard players set @e[tag=dd.actors] dd_factor 1
scoreboard players set @e[tag=dd.actors] dd_dchosen 0
scoreboard players set @s dd_state 5
scoreboard players set @s dd_dtime 200
scoreboard players set @s dd_turn_clock 0
scoreboard players set @s dd_autopass -1
# 原中文：["加倍阶段：10秒内选择不加倍×1、加倍×2或超级加倍×4；未选择视为不加倍。每名农民仅影响自己与地主之间的一份。"]
tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.double.begin.text_001","fallback":"加倍阶段：10秒内选择不加倍×1、加倍×2或超级加倍×4；未选择视为不加倍。每名农民仅影响自己与地主之间的一份。",color:"gold"}
execute as @e[tag=dd.actors,tag=dd.bot] run function doudizhu:double/bot
tag @s add dd.current
# The first stage tick opens dialogs after the bidding callback has cleared its old window.
function doudizhu:input/sync
