scoreboard players add #living sgs_ctx 1
execute if score @s sgs_role matches 1 run scoreboard players add #lord sgs_ctx 1
execute if score @s sgs_role matches 3 run scoreboard players add #rebels sgs_ctx 1
execute if score @s sgs_role matches 4 run scoreboard players add #renegades sgs_ctx 1
execute if score @s sgs_team matches 1 run scoreboard players add #red sgs_ctx 1
execute if score @s sgs_team matches 2 run scoreboard players add #blue sgs_ctx 1
execute if score @s sgs_team matches 1 if score @s sgs_leader matches 1 run scoreboard players add #red_leader sgs_ctx 1
execute if score @s sgs_team matches 2 if score @s sgs_leader matches 1 run scoreboard players add #blue_leader sgs_ctx 1
