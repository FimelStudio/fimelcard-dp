# Keep distinct selections plus the best alternative card type.
execute unless score #bot_cost dd_ctx < #plan_cost1 dd_ctx unless score #type dd_ctx = #plan_type1 dd_ctx if score #bot_cost dd_ctx < #plan_cost4 dd_ctx run function doudizhu:bot/plan_insert4
execute if score #plan_cost1 dd_ctx matches ..2147483646 unless entity @e[tag=dd.hand,tag=!dd.plan1,scores={dd_selected=1}] unless entity @e[tag=dd.hand,tag=dd.plan1,scores={dd_selected=0}] run return 0
execute if score #plan_cost2 dd_ctx matches ..2147483646 unless entity @e[tag=dd.hand,tag=!dd.plan2,scores={dd_selected=1}] unless entity @e[tag=dd.hand,tag=dd.plan2,scores={dd_selected=0}] run return 0
execute if score #plan_cost3 dd_ctx matches ..2147483646 unless entity @e[tag=dd.hand,tag=!dd.plan3,scores={dd_selected=1}] unless entity @e[tag=dd.hand,tag=dd.plan3,scores={dd_selected=0}] run return 0
execute if score #bot_cost dd_ctx < #plan_cost1 dd_ctx run return run function doudizhu:bot/plan_insert1
execute if score #bot_cost dd_ctx < #plan_cost2 dd_ctx run return run function doudizhu:bot/plan_insert2
execute if score #bot_cost dd_ctx < #plan_cost3 dd_ctx run return run function doudizhu:bot/plan_insert3
