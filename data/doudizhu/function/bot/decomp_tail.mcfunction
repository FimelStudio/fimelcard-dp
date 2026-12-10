execute if score #p3 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p3 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p3 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p4 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p4 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p4 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p5 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p5 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p5 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p6 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p6 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p6 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p7 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p7 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p7 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p8 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p8 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p8 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p9 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p9 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p9 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p10 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p10 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p10 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p11 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p11 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p11 dd_ctx matches 1 run scoreboard players add #p_low dd_ctx 1
execute if score #p12 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p12 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p13 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p13 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p14 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p14 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p15 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p15 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p16 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p16 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
execute if score #p17 dd_ctx matches 1..2 run scoreboard players add #p_groups dd_ctx 1
execute if score #p17 dd_ctx matches 1..2 run scoreboard players add #p_wings dd_ctx 1
scoreboard players operation #p_low dd_ctx -= #p_triples dd_ctx
scoreboard players set #p_zero dd_ctx 0
scoreboard players operation #p_low dd_ctx > #p_zero dd_ctx
scoreboard players operation #p_triples dd_ctx < #p_wings dd_ctx
scoreboard players operation #p_groups dd_ctx -= #p_triples dd_ctx
scoreboard players operation #p_score dd_ctx = #p_groups dd_ctx
scoreboard players set #p_weight dd_ctx 32
scoreboard players operation #p_score dd_ctx *= #p_weight dd_ctx
scoreboard players set #p_weight dd_ctx 8
scoreboard players operation #p_low dd_ctx *= #p_weight dd_ctx
scoreboard players operation #p_score dd_ctx += #p_low dd_ctx
execute unless score #p_score dd_ctx < #decomp_best dd_ctx run return 0
scoreboard players operation #decomp_best dd_ctx = #p_score dd_ctx
scoreboard players operation #decomp_turns dd_ctx = #p_groups dd_ctx
