scoreboard players set @e[tag=dd.hand] dd_selected 0
$scoreboard players set @e[tag=dd.hand,tag=dd.plan$(slot)] dd_selected 1
function doudizhu:rules/classify
$scoreboard players operation #plan_score dd_ctx = #plan_cost$(slot) dd_ctx
$scoreboard players operation #plan_score dd_ctx -= #plan_shape$(slot) dd_ctx
function doudizhu:bot/plan_pressure
scoreboard players set #decomp_best dd_ctx 2147483647
scoreboard players set #runout_turns dd_ctx 20
scoreboard players set #decomp_turns dd_ctx 20
function doudizhu:bot/decomp_variant1
function doudizhu:bot/decomp_variant2
function doudizhu:bot/decomp_variant3
scoreboard players operation #plan_score dd_ctx += #decomp_best dd_ctx
scoreboard players set #continuation_spent dd_ctx 0
scoreboard players operation #continuation_gain dd_ctx = #r3 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold3 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r4 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold4 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r5 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold5 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r6 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold6 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r7 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold7 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r8 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold8 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r9 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold9 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r10 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold10 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r11 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold11 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r12 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold12 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r13 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold13 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r14 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold14 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r15 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold15 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r16 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold16 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
scoreboard players operation #continuation_gain dd_ctx = #r17 dd_ctx
scoreboard players operation #continuation_gain dd_ctx *= #hold17 dd_ctx
scoreboard players operation #continuation_spent dd_ctx += #continuation_gain dd_ctx
execute if score #bot_type dd_ctx matches 1.. if score #continuation_spent dd_ctx matches 8.. if score #decomp_turns dd_ctx matches 3.. run scoreboard players operation #plan_score dd_ctx += #decomp_low dd_ctx
execute if score #bot_type dd_ctx matches 1.. if score #continuation_spent dd_ctx matches 8.. if score #decomp_turns dd_ctx matches 3.. if score #plan_replies dd_ctx matches 1.. run scoreboard players add #plan_score dd_ctx 12
scoreboard players set #plan_weight dd_ctx 1
scoreboard players operation #plan_replies dd_ctx *= #plan_weight dd_ctx
execute if score #decomp_turns dd_ctx matches 1.. run scoreboard players operation #plan_score dd_ctx += #plan_replies dd_ctx
# A one-card opponent cannot interrupt any multi-card group. Attach
# contestable singles to triples, leaving at most one for the final play.
execute if score #plan_replies dd_ctx matches 0 if score #bot_enemy_max dd_ctx matches 1 if score #runout_turns dd_ctx matches ..19 run scoreboard players set #plan_score dd_ctx -50000
execute if score #plan_replies dd_ctx matches 0 if score #bot_enemy_max dd_ctx matches 1 if score #runout_turns dd_ctx matches ..19 run scoreboard players operation #plan_score dd_ctx += #runout_turns dd_ctx
execute if score #plan_replies dd_ctx matches 0 if score #decomp_turns dd_ctx matches 1 run scoreboard players set #plan_score dd_ctx -50000
execute if score #plan_replies dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 unless score #bot_feed_single dd_ctx matches 1 run scoreboard players add #plan_score dd_ctx 192
execute if score #plan_replies dd_ctx matches 1.. if score #bot_enemy_min dd_ctx matches 2 if score #type dd_ctx matches 2 run scoreboard players add #plan_score dd_ctx 192
execute if score #bot_team_last dd_ctx matches 1 if score #bot_mate_count dd_ctx matches 3.. if score #plan_replies dd_ctx matches 0 if score #decomp_turns dd_ctx matches 1..3 if score #decomp_low dd_ctx matches ..8 unless score #plan_score dd_ctx matches ..-40000 run scoreboard players remove #plan_score dd_ctx 140
function doudizhu:bot/route_score
execute unless score #plan_score dd_ctx < #plan_best dd_ctx run return 0
scoreboard players operation #plan_best dd_ctx = #plan_score dd_ctx
tag @e[tag=dd.hand] remove dd.plan_pick
tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.plan_pick
