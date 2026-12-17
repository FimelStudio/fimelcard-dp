# Public upper bounds of same-type replies, with wing feasibility and bombs.
scoreboard players set #q_replies dd_ctx 0
scoreboard players set #q_copies dd_ctx 1
execute if score #q_type dd_ctx matches 2 run scoreboard players set #q_copies dd_ctx 2
execute if score #q_type dd_ctx matches 3..5 run scoreboard players set #q_copies dd_ctx 3
execute if score #q_type dd_ctx matches 11..13 run scoreboard players set #q_copies dd_ctx 4
scoreboard players set #q_pair_wings dd_ctx 0
execute if score #unseen3 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen4 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen5 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen6 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen7 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen8 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen9 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen10 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen11 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen12 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen13 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen14 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
execute if score #unseen15 dd_ctx matches 2.. run scoreboard players add #q_pair_wings dd_ctx 1
scoreboard players set #q_rank dd_ctx 3
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen3 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen3 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 4
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen4 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen4 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 5
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen5 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen5 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 6
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen6 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen6 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 7
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen7 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen7 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 8
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen8 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen8 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 9
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen9 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen9 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 10
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen10 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen10 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 11
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen11 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen11 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 12
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen12 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen12 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 13
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen13 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen13 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 14
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen14 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen14 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 15
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen15 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen15 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 16
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen16 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen16 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 17
execute unless score #q_type dd_ctx matches 6..10 unless score #q_type dd_ctx matches 14 if score #q_rank dd_ctx > #q_high dd_ctx unless score #unseen17 dd_ctx < #q_copies dd_ctx unless score #q_type dd_ctx matches 5 run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 5 if score #q_pair_wings dd_ctx matches 2.. if score #q_rank dd_ctx > #q_high dd_ctx if score #unseen17 dd_ctx matches 3.. run scoreboard players add #q_replies dd_ctx 1
execute if score #q_type dd_ctx matches 6..10 run function doudizhu:bot/route_sequence
execute if score #bot_enemy_max dd_ctx < #q_n dd_ctx run scoreboard players set #q_replies dd_ctx 0
execute if score #q_type dd_ctx matches ..12 if score #bot_enemy_max dd_ctx matches 4.. run scoreboard players operation #q_replies dd_ctx += #unseen_bombs dd_ctx
execute if score #q_type dd_ctx matches ..13 if score #bot_enemy_max dd_ctx matches 2.. run scoreboard players operation #q_replies dd_ctx += #unseen_rocket dd_ctx
