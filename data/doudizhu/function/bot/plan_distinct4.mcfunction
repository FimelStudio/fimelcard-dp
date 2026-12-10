execute unless entity @e[tag=dd.hand,tag=dd.plan4,tag=!dd.plan1] unless entity @e[tag=dd.hand,tag=dd.plan1,tag=!dd.plan4] run return 0
execute unless entity @e[tag=dd.hand,tag=dd.plan4,tag=!dd.plan2] unless entity @e[tag=dd.hand,tag=dd.plan2,tag=!dd.plan4] run return 0
execute unless entity @e[tag=dd.hand,tag=dd.plan4,tag=!dd.plan3] unless entity @e[tag=dd.hand,tag=dd.plan3,tag=!dd.plan4] run return 0
function doudizhu:bot/plan_candidate {slot:4}
