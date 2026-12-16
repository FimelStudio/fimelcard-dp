scoreboard players set #bot_found dd_ctx 1
scoreboard players set #bot_best_cost dd_ctx 0
tag @e[tag=dd.hand] remove dd.bot_best
tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.bot_best
