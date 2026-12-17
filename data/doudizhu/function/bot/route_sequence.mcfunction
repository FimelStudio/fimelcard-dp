scoreboard players set #q_copies dd_ctx 1
scoreboard players set #q_unit dd_ctx 1
execute if score #q_type dd_ctx matches 7 run scoreboard players set #q_copies dd_ctx 2
execute if score #q_type dd_ctx matches 7 run scoreboard players set #q_unit dd_ctx 2
execute if score #q_type dd_ctx matches 8..10 run scoreboard players set #q_copies dd_ctx 3
execute if score #q_type dd_ctx matches 8 run scoreboard players set #q_unit dd_ctx 3
execute if score #q_type dd_ctx matches 9 run scoreboard players set #q_unit dd_ctx 4
execute if score #q_type dd_ctx matches 10 run scoreboard players set #q_unit dd_ctx 5
scoreboard players operation #q_need dd_ctx = #q_n dd_ctx
scoreboard players operation #q_need dd_ctx /= #q_unit dd_ctx
scoreboard players set #q_run dd_ctx 0
scoreboard players set #q_rank dd_ctx 3
execute if score #unseen3 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen3 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 4
execute if score #unseen4 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen4 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 5
execute if score #unseen5 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen5 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 6
execute if score #unseen6 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen6 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 7
execute if score #unseen7 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen7 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 8
execute if score #unseen8 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen8 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 9
execute if score #unseen9 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen9 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 10
execute if score #unseen10 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen10 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 11
execute if score #unseen11 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen11 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 12
execute if score #unseen12 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen12 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 13
execute if score #unseen13 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen13 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
scoreboard players set #q_rank dd_ctx 14
execute if score #unseen14 dd_ctx < #q_copies dd_ctx run scoreboard players set #q_run dd_ctx 0
execute unless score #unseen14 dd_ctx < #q_copies dd_ctx run scoreboard players add #q_run dd_ctx 1
execute unless score #q_run dd_ctx < #q_need dd_ctx if score #q_rank dd_ctx > #q_high dd_ctx run scoreboard players add #q_replies dd_ctx 1
