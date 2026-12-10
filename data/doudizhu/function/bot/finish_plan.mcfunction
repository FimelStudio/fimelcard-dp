# Bounded two-move check: can the complete residual hand be played at once?
execute if score #n dd_ctx = #bot_total dd_ctx run return 0
tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.ai_candidate
scoreboard players set @e[tag=dd.hand] dd_selected 1
scoreboard players set @e[tag=dd.hand,tag=dd.ai_candidate] dd_selected 0
function doudizhu:rules/classify
execute if score #type dd_ctx matches 1.. if score #bot_control dd_ctx matches 1 if score #unseen_bombs dd_ctx matches 0 if score #unseen_rocket dd_ctx matches 0 run scoreboard players remove #bot_cost dd_ctx 220
execute if score #type dd_ctx matches 1.. run scoreboard players remove #bot_cost dd_ctx 22
scoreboard players set @e[tag=dd.hand] dd_selected 0
scoreboard players set @e[tag=dd.hand,tag=dd.ai_candidate] dd_selected 1
tag @e[tag=dd.hand] remove dd.ai_candidate
# Restore every classification scratch score for consider and subsequent candidates.
function doudizhu:rules/classify
