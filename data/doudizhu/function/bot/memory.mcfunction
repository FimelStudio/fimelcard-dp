# Deck minus own hand minus public discards; never inspect an opponent rank.
scoreboard players set #unseen_single dd_ctx 0
scoreboard players set #unseen_pair dd_ctx 0
scoreboard players set #unseen_bombs dd_ctx 0
scoreboard players set #unseen3 dd_ctx 4
scoreboard players operation #unseen3 dd_ctx -= #have3 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=3}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen3 dd_ctx 1
execute if score #unseen3 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 3
execute if score #unseen3 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 3
execute if score #unseen3 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen4 dd_ctx 4
scoreboard players operation #unseen4 dd_ctx -= #have4 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=4}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen4 dd_ctx 1
execute if score #unseen4 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 4
execute if score #unseen4 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 4
execute if score #unseen4 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen5 dd_ctx 4
scoreboard players operation #unseen5 dd_ctx -= #have5 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=5}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen5 dd_ctx 1
execute if score #unseen5 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 5
execute if score #unseen5 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 5
execute if score #unseen5 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen6 dd_ctx 4
scoreboard players operation #unseen6 dd_ctx -= #have6 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=6}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen6 dd_ctx 1
execute if score #unseen6 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 6
execute if score #unseen6 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 6
execute if score #unseen6 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen7 dd_ctx 4
scoreboard players operation #unseen7 dd_ctx -= #have7 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=7}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen7 dd_ctx 1
execute if score #unseen7 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 7
execute if score #unseen7 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 7
execute if score #unseen7 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen8 dd_ctx 4
scoreboard players operation #unseen8 dd_ctx -= #have8 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=8}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen8 dd_ctx 1
execute if score #unseen8 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 8
execute if score #unseen8 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 8
execute if score #unseen8 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen9 dd_ctx 4
scoreboard players operation #unseen9 dd_ctx -= #have9 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=9}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen9 dd_ctx 1
execute if score #unseen9 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 9
execute if score #unseen9 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 9
execute if score #unseen9 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen10 dd_ctx 4
scoreboard players operation #unseen10 dd_ctx -= #have10 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=10}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen10 dd_ctx 1
execute if score #unseen10 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 10
execute if score #unseen10 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 10
execute if score #unseen10 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen11 dd_ctx 4
scoreboard players operation #unseen11 dd_ctx -= #have11 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=11}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen11 dd_ctx 1
execute if score #unseen11 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 11
execute if score #unseen11 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 11
execute if score #unseen11 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen12 dd_ctx 4
scoreboard players operation #unseen12 dd_ctx -= #have12 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=12}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen12 dd_ctx 1
execute if score #unseen12 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 12
execute if score #unseen12 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 12
execute if score #unseen12 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen13 dd_ctx 4
scoreboard players operation #unseen13 dd_ctx -= #have13 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=13}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen13 dd_ctx 1
execute if score #unseen13 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 13
execute if score #unseen13 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 13
execute if score #unseen13 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen14 dd_ctx 4
scoreboard players operation #unseen14 dd_ctx -= #have14 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=14}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen14 dd_ctx 1
execute if score #unseen14 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 14
execute if score #unseen14 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 14
execute if score #unseen14 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen15 dd_ctx 4
scoreboard players operation #unseen15 dd_ctx -= #have15 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=15}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen15 dd_ctx 1
execute if score #unseen15 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 15
execute if score #unseen15 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 15
execute if score #unseen15 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen16 dd_ctx 1
scoreboard players operation #unseen16 dd_ctx -= #have16 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=16}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen16 dd_ctx 1
execute if score #unseen16 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 16
execute if score #unseen16 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 16
execute if score #unseen16 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen17 dd_ctx 1
scoreboard players operation #unseen17 dd_ctx -= #have17 dd_ctx
execute as @e[tag=dd.card,scores={dd_owner=-1,dd_rank=17}] if score @s dd_id = #bot_table dd_ctx run scoreboard players remove #unseen17 dd_ctx 1
execute if score #unseen17 dd_ctx matches 1.. run scoreboard players set #unseen_single dd_ctx 17
execute if score #unseen17 dd_ctx matches 2.. run scoreboard players set #unseen_pair dd_ctx 17
execute if score #unseen17 dd_ctx matches 4 run scoreboard players add #unseen_bombs dd_ctx 1
scoreboard players set #unseen_rocket dd_ctx 0
execute if score #unseen16 dd_ctx matches 1 if score #unseen17 dd_ctx matches 1 run scoreboard players set #unseen_rocket dd_ctx 1
