$execute if score #have16 dd_ctx matches 1 if score #have17 dd_ctx matches 1 if entity @e[tag=dd.hand,scores={dd_rank=16,dd_selected=1}] if entity @e[tag=dd.hand,scores={dd_rank=17,dd_selected=1}] run function doudizhu:bot/check_rocket_wing {blocked:$(blocked)}
execute if score #wing_need dd_ctx matches 1.. run return 0
# Construction has known shape. Count actual selections; official rules recheck at commit.
$scoreboard players set #type dd_ctx $(kind)
$scoreboard players set #n dd_ctx $(size)
$scoreboard players set #high dd_ctx $(high)
scoreboard players set #r3 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=3,dd_selected=1}] run scoreboard players add #r3 dd_ctx 1
scoreboard players set #r4 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=4,dd_selected=1}] run scoreboard players add #r4 dd_ctx 1
scoreboard players set #r5 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=5,dd_selected=1}] run scoreboard players add #r5 dd_ctx 1
scoreboard players set #r6 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=6,dd_selected=1}] run scoreboard players add #r6 dd_ctx 1
scoreboard players set #r7 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=7,dd_selected=1}] run scoreboard players add #r7 dd_ctx 1
scoreboard players set #r8 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=8,dd_selected=1}] run scoreboard players add #r8 dd_ctx 1
scoreboard players set #r9 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=9,dd_selected=1}] run scoreboard players add #r9 dd_ctx 1
scoreboard players set #r10 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=10,dd_selected=1}] run scoreboard players add #r10 dd_ctx 1
scoreboard players set #r11 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=11,dd_selected=1}] run scoreboard players add #r11 dd_ctx 1
scoreboard players set #r12 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=12,dd_selected=1}] run scoreboard players add #r12 dd_ctx 1
scoreboard players set #r13 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=13,dd_selected=1}] run scoreboard players add #r13 dd_ctx 1
scoreboard players set #r14 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=14,dd_selected=1}] run scoreboard players add #r14 dd_ctx 1
scoreboard players set #r15 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=15,dd_selected=1}] run scoreboard players add #r15 dd_ctx 1
scoreboard players set #r16 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=16,dd_selected=1}] run scoreboard players add #r16 dd_ctx 1
scoreboard players set #r17 dd_ctx 0
execute as @e[tag=dd.hand,scores={dd_rank=17,dd_selected=1}] run scoreboard players add #r17 dd_ctx 1
function doudizhu:bot/consider
$execute unless score #bot_probe dd_ctx matches 1..2 if score #type dd_ctx matches 4..5 run function doudizhu:bot/plan_wing_alternatives {low:$(low),high:$(high),unit:$(unit)}
