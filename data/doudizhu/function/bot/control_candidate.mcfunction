# Audit whole bombs before the shortlist can discard a winning route.
execute unless score #type dd_ctx matches 13..14 run return 0
execute if score #bot_total dd_ctx matches 11.. run return 0
scoreboard players operation #q_n dd_ctx = #n dd_ctx
scoreboard players operation #q_type dd_ctx = #type dd_ctx
scoreboard players operation #q_high dd_ctx = #high dd_ctx
function doudizhu:bot/route_pressure
execute unless score #q_replies dd_ctx matches 0 run return 0
function doudizhu:bot/route_scan
execute if score #route_turns dd_ctx matches ..19 run scoreboard players set #bot_cost dd_ctx -30000
