# Bank a bomb only with a public unbeatable recapture and no immediate enemy exit.
execute unless score #type dd_ctx matches 11 run return 0
execute unless score #bot_type dd_ctx matches 0 run return 0
execute unless score #bot_enemy_min dd_ctx matches 5.. run return 0
scoreboard players set #q_n dd_ctx 4
scoreboard players set #q_type dd_ctx 13
scoreboard players operation #q_high dd_ctx = #high dd_ctx
function doudizhu:bot/route_pressure
execute if score #q_replies dd_ctx matches 0 run scoreboard players set #bot_cost dd_ctx -40000
