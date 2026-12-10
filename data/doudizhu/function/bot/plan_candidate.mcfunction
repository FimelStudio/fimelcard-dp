scoreboard players set @e[tag=dd.hand] dd_selected 0
$scoreboard players set @e[tag=dd.hand,tag=dd.plan$(slot)] dd_selected 1
function doudizhu:rules/classify
$scoreboard players operation #plan_score dd_ctx = #plan_cost$(slot) dd_ctx
$scoreboard players operation #plan_score dd_ctx -= #plan_shape$(slot) dd_ctx
function doudizhu:bot/plan_pressure
scoreboard players set #decomp_best dd_ctx 2147483647
scoreboard players set #decomp_turns dd_ctx 20
function doudizhu:bot/decomp_variant1
function doudizhu:bot/decomp_variant2
function doudizhu:bot/decomp_variant3
scoreboard players operation #plan_score dd_ctx += #decomp_best dd_ctx
scoreboard players set #plan_weight dd_ctx 1
scoreboard players operation #plan_replies dd_ctx *= #plan_weight dd_ctx
execute if score #decomp_turns dd_ctx matches 1.. run scoreboard players operation #plan_score dd_ctx += #plan_replies dd_ctx
execute if score #plan_replies dd_ctx matches 0 if score #decomp_turns dd_ctx matches 1 run scoreboard players set #plan_score dd_ctx -50000
execute if score #plan_replies dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 unless score #bot_feed_single dd_ctx matches 1 run scoreboard players add #plan_score dd_ctx 192
execute if score #plan_replies dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 2 if score #type dd_ctx matches 2 run scoreboard players add #plan_score dd_ctx 192
execute unless score #plan_score dd_ctx < #plan_best dd_ctx run return 0
scoreboard players operation #plan_best dd_ctx = #plan_score dd_ctx
tag @e[tag=dd.hand] remove dd.plan_pick
tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.plan_pick
