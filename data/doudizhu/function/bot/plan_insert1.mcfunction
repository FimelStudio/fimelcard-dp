execute if score #plan_cost1 dd_ctx matches ..2147483646 unless score #type dd_ctx = #plan_type1 dd_ctx run function doudizhu:bot/plan_demote1
tag @e[tag=dd.hand] remove dd.plan3
tag @e[tag=dd.hand,tag=dd.plan2] add dd.plan3
scoreboard players operation #plan_cost3 dd_ctx = #plan_cost2 dd_ctx
scoreboard players operation #plan_shape3 dd_ctx = #plan_shape2 dd_ctx
scoreboard players operation #plan_type3 dd_ctx = #plan_type2 dd_ctx
tag @e[tag=dd.hand] remove dd.plan2
tag @e[tag=dd.hand,tag=dd.plan1] add dd.plan2
scoreboard players operation #plan_cost2 dd_ctx = #plan_cost1 dd_ctx
scoreboard players operation #plan_shape2 dd_ctx = #plan_shape1 dd_ctx
scoreboard players operation #plan_type2 dd_ctx = #plan_type1 dd_ctx
tag @e[tag=dd.hand] remove dd.plan1
tag @e[tag=dd.hand,scores={dd_selected=1}] add dd.plan1
scoreboard players operation #plan_cost1 dd_ctx = #bot_cost dd_ctx
scoreboard players operation #plan_shape1 dd_ctx = #shape_groups dd_ctx
scoreboard players operation #plan_type1 dd_ctx = #type dd_ctx
