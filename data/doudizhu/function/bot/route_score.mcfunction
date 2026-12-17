execute if score #n dd_ctx = #bot_total dd_ctx run return 0
execute if score #bot_total dd_ctx matches 11.. run return 0
function doudizhu:bot/route_scan
execute if score #plan_replies dd_ctx matches 0 if score #route_turns dd_ctx matches ..19 run scoreboard players set #plan_score dd_ctx -50000
execute if score #plan_replies dd_ctx matches 0 if score #route_turns dd_ctx matches ..19 run scoreboard players operation #plan_score dd_ctx += #route_turns dd_ctx
scoreboard players operation #recapture_limit dd_ctx = #n dd_ctx
execute if score #unseen_bombs dd_ctx matches 1.. if score #recapture_limit dd_ctx matches ..3 run scoreboard players set #recapture_limit dd_ctx 4
execute if score #unseen_rocket dd_ctx matches 1 if score #recapture_limit dd_ctx matches ..1 run scoreboard players set #recapture_limit dd_ctx 2
execute if score #route_recapture dd_ctx matches 1 if score #bot_enemy_min dd_ctx > #recapture_limit dd_ctx unless score #plan_score dd_ctx matches ..-45000 run scoreboard players set #plan_score dd_ctx -45000
