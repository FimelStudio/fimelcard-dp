$scoreboard players set #alt_unit dd_ctx $(unit)
$scoreboard players set #alt_body dd_ctx $(low)
$execute unless score #alt_body dd_ctx matches $(high) run return 0
$execute if score #have3 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 3 unless entity @e[tag=dd.hand,scores={dd_rank=3,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:3,unit:$(unit)}
$execute if score #have4 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 4 unless entity @e[tag=dd.hand,scores={dd_rank=4,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:4,unit:$(unit)}
$execute if score #have5 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 5 unless entity @e[tag=dd.hand,scores={dd_rank=5,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:5,unit:$(unit)}
$execute if score #have6 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 6 unless entity @e[tag=dd.hand,scores={dd_rank=6,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:6,unit:$(unit)}
$execute if score #have7 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 7 unless entity @e[tag=dd.hand,scores={dd_rank=7,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:7,unit:$(unit)}
$execute if score #have8 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 8 unless entity @e[tag=dd.hand,scores={dd_rank=8,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:8,unit:$(unit)}
$execute if score #have9 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 9 unless entity @e[tag=dd.hand,scores={dd_rank=9,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:9,unit:$(unit)}
$execute if score #have10 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 10 unless entity @e[tag=dd.hand,scores={dd_rank=10,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:10,unit:$(unit)}
$execute if score #have11 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 11 unless entity @e[tag=dd.hand,scores={dd_rank=11,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:11,unit:$(unit)}
$execute if score #have12 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 12 unless entity @e[tag=dd.hand,scores={dd_rank=12,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:12,unit:$(unit)}
$execute if score #have13 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 13 unless entity @e[tag=dd.hand,scores={dd_rank=13,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:13,unit:$(unit)}
$execute if score #have14 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 14 unless entity @e[tag=dd.hand,scores={dd_rank=14,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:14,unit:$(unit)}
$execute if score #have15 dd_ctx matches $(unit) unless score #alt_body dd_ctx matches 15 unless entity @e[tag=dd.hand,scores={dd_rank=15,dd_selected=1}] run function doudizhu:bot/plan_alt_wing {body:$(low),rank:15,unit:$(unit)}
$execute if score #have16 dd_ctx matches 1 if score #alt_unit dd_ctx matches 1 unless score #have17 dd_ctx matches 1 run function doudizhu:bot/plan_alt_wing {body:$(low),rank:16,unit:1}
$execute if score #have17 dd_ctx matches 1 if score #alt_unit dd_ctx matches 1 unless score #have16 dd_ctx matches 1 run function doudizhu:bot/plan_alt_wing {body:$(low),rank:17,unit:1}
