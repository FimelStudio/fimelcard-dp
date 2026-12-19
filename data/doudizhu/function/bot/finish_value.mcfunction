# Bank a bomb only with a public unbeatable recapture and no immediate enemy exit.
execute unless score #type dd_ctx matches 11 run return 0
execute unless score #bot_type dd_ctx matches 0 run return 0
scoreboard players set #finish_pair dd_ctx 0
execute if score #have3 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have4 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have5 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have6 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have7 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have8 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have9 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have10 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have11 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have12 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have13 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have14 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
execute if score #have15 dd_ctx matches 2 run scoreboard players set #finish_pair dd_ctx 1
# Bomb then final pair is safe even against a reported single; two
# separate weak singles instead require a safe recapture opportunity.
execute unless score #finish_pair dd_ctx matches 1 unless score #bot_enemy_min dd_ctx matches 5.. run return 0
scoreboard players set #q_n dd_ctx 4
scoreboard players set #q_type dd_ctx 13
scoreboard players operation #q_high dd_ctx = #high dd_ctx
function doudizhu:bot/route_pressure
execute if score #q_replies dd_ctx matches 0 run scoreboard players set #bot_cost dd_ctx -40000
