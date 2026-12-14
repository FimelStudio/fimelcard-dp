title @s times 0 45 10
# 原中文：["受到 $(amount) 点伤害"]
$title @s subtitle {"translate":"fimel_card.game.24.sanguosha.feedback.element_damage.text_001","fallback":"受到 %1$s 点伤害","with":[{"translate":"$(amount)","fallback":"$(amount)"}],color:"red"}
title @s title {text:" "}
particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.06 18 force
execute if data storage sanguosha:fx damage{element:"fire"} run particle minecraft:flame ~ ~1 ~ 0.3 0.5 0.3 0.025 24 force
execute if data storage sanguosha:fx damage{element:"thunder"} run particle minecraft:electric_spark ~ ~1 ~ 0.35 0.5 0.35 0.12 30 force
