title @s times 0 45 10
$title @s subtitle {text:"受到 $(amount) 点伤害",color:"red"}
title @s title {text:" "}
particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.06 18 force
execute if data storage sanguosha:fx damage{element:"fire"} run particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.025 24 force
execute if data storage sanguosha:fx damage{element:"thunder"} run particle minecraft:electric_spark ~ ~1 ~ 0.35 0.5 0.35 0.12 30 force
