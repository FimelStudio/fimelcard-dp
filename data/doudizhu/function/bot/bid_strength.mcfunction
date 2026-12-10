# Auction uses the 17-card own hand only; no bottom cards or opponents.
function doudizhu:bot/counts
scoreboard players set #bid_strength dd_ctx 0
scoreboard players set #bid_run dd_ctx 0
execute if score #have3 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have3 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have3 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have3 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have3 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have4 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have4 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have4 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have4 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have4 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have5 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have5 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have5 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have5 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have5 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have6 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have6 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have6 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have6 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have6 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have7 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have7 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have7 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have7 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have7 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have8 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have8 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have8 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have8 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have8 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have9 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have9 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have9 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have9 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have9 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have10 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have10 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have10 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have10 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have10 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have11 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have11 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have11 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have11 dd_ctx matches 1 run scoreboard players remove #bid_strength dd_ctx 1
execute if score #have11 dd_ctx matches 3 run scoreboard players add #bid_strength dd_ctx 2
execute if score #have12 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have12 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have12 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have13 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have13 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have13 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have14 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute unless score #have14 dd_ctx matches 1.. run scoreboard players set #bid_run dd_ctx 0
execute if score #have14 dd_ctx matches 1.. run scoreboard players add #bid_run dd_ctx 1
execute if score #bid_run dd_ctx matches 5 run scoreboard players add #bid_strength dd_ctx 4
execute if score #bid_run dd_ctx matches 6.. run scoreboard players add #bid_strength dd_ctx 1
execute if score #have15 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute if score #have16 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
execute if score #have17 dd_ctx matches 4 run scoreboard players add #bid_strength dd_ctx 9
scoreboard players operation #bid_gain dd_ctx = #have14 dd_ctx
scoreboard players set #bid_weight dd_ctx 1
scoreboard players operation #bid_gain dd_ctx *= #bid_weight dd_ctx
scoreboard players operation #bid_strength dd_ctx += #bid_gain dd_ctx
scoreboard players operation #bid_gain dd_ctx = #have15 dd_ctx
scoreboard players set #bid_weight dd_ctx 3
scoreboard players operation #bid_gain dd_ctx *= #bid_weight dd_ctx
scoreboard players operation #bid_strength dd_ctx += #bid_gain dd_ctx
scoreboard players operation #bid_gain dd_ctx = #have16 dd_ctx
scoreboard players set #bid_weight dd_ctx 4
scoreboard players operation #bid_gain dd_ctx *= #bid_weight dd_ctx
scoreboard players operation #bid_strength dd_ctx += #bid_gain dd_ctx
scoreboard players operation #bid_gain dd_ctx = #have17 dd_ctx
scoreboard players set #bid_weight dd_ctx 6
scoreboard players operation #bid_gain dd_ctx *= #bid_weight dd_ctx
scoreboard players operation #bid_strength dd_ctx += #bid_gain dd_ctx
execute if score #have16 dd_ctx matches 1 if score #have17 dd_ctx matches 1 run scoreboard players add #bid_strength dd_ctx 5
scoreboard players set #bid_target dd_ctx 0
execute if score #bid_strength dd_ctx matches 6.. run scoreboard players set #bid_target dd_ctx 1
execute if score #bid_strength dd_ctx matches 12.. run scoreboard players set #bid_target dd_ctx 2
execute if score #bid_strength dd_ctx matches 19.. run scoreboard players set #bid_target dd_ctx 3
