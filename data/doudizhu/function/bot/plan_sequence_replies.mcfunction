scoreboard players set #plan_copies dd_ctx 1
scoreboard players set #plan_unit dd_ctx 1
execute if score #type dd_ctx matches 7 run scoreboard players set #plan_copies dd_ctx 2
execute if score #type dd_ctx matches 7 run scoreboard players set #plan_unit dd_ctx 2
execute if score #type dd_ctx matches 8..10 run scoreboard players set #plan_copies dd_ctx 3
execute if score #type dd_ctx matches 8 run scoreboard players set #plan_unit dd_ctx 3
execute if score #type dd_ctx matches 9 run scoreboard players set #plan_unit dd_ctx 4
execute if score #type dd_ctx matches 10 run scoreboard players set #plan_unit dd_ctx 5
scoreboard players operation #plan_need dd_ctx = #n dd_ctx
scoreboard players operation #plan_need dd_ctx /= #plan_unit dd_ctx
scoreboard players set #plan_run dd_ctx 0
scoreboard players set #plan_rank dd_ctx 3
execute if score #unseen3 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen3 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 4
execute if score #unseen4 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen4 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 5
execute if score #unseen5 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen5 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 6
execute if score #unseen6 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen6 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 7
execute if score #unseen7 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen7 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 8
execute if score #unseen8 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen8 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 9
execute if score #unseen9 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen9 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 10
execute if score #unseen10 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen10 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 11
execute if score #unseen11 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen11 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 12
execute if score #unseen12 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen12 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 13
execute if score #unseen13 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen13 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
scoreboard players set #plan_rank dd_ctx 14
execute if score #unseen14 dd_ctx < #plan_copies dd_ctx run scoreboard players set #plan_run dd_ctx 0
execute unless score #unseen14 dd_ctx < #plan_copies dd_ctx run scoreboard players add #plan_run dd_ctx 1
execute unless score #plan_run dd_ctx < #plan_need dd_ctx if score #plan_rank dd_ctx > #high dd_ctx run scoreboard players add #plan_replies dd_ctx 1
