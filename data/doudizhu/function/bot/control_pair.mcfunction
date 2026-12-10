scoreboard players set #lower_pair dd_ctx 0
execute if score #left11 dd_ctx matches 2 run scoreboard players set #lower_pair dd_ctx 1
execute if score #left12 dd_ctx matches 2 run scoreboard players set #lower_pair dd_ctx 1
execute if score #left13 dd_ctx matches 2 run scoreboard players set #lower_pair dd_ctx 1
execute if score #lower_pair dd_ctx matches 1 run scoreboard players remove #bot_cost dd_ctx 80
