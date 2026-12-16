scoreboard players set #plan_best dd_ctx 2147483647
tag @e[tag=dd.hand] remove dd.plan_pick
execute if score #plan_cost1 dd_ctx matches ..2147483646 run function doudizhu:bot/plan_candidate {slot:1}
execute if score #plan_cost2 dd_ctx matches ..2147483646 run function doudizhu:bot/plan_candidate {slot:2}
execute if score #plan_cost3 dd_ctx matches ..2147483646 run function doudizhu:bot/plan_candidate {slot:3}
execute if score #plan_cost4 dd_ctx matches ..2147483646 run function doudizhu:bot/plan_distinct4
execute if score #bot_type dd_ctx matches 1.. run function doudizhu:bot/plan_pass
tag @e[tag=dd.hand] remove dd.bot_best
tag @e[tag=dd.hand,tag=dd.plan_pick] add dd.bot_best
scoreboard players operation #bot_best_cost dd_ctx = #plan_best dd_ctx
tag @e[tag=dd.hand] remove dd.plan_pick
tag @e[tag=dd.hand] remove dd.plan1
tag @e[tag=dd.hand] remove dd.plan2
tag @e[tag=dd.hand] remove dd.plan3
tag @e[tag=dd.hand] remove dd.plan4
