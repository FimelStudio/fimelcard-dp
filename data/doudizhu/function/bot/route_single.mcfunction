scoreboard players set #p_run dd_ctx 0
execute if score #p_run dd_ctx matches 5.. unless score #p3 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p3 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p3 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p3 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:2}
execute unless score #p3 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p3 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p4 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p4 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p4 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p4 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:3}
execute unless score #p4 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p4 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p5 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p5 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p5 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p5 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:4}
execute unless score #p5 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p5 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p6 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p6 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p6 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p6 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:5}
execute unless score #p6 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p6 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p7 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p7 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p7 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p7 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:6}
execute unless score #p7 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p7 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p3 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p4 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p5 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p6 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p7 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p7 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p8 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p8 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p8 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p8 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:7}
execute unless score #p8 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p8 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p4 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p5 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p6 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p7 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p8 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p8 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p9 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p9 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p9 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p9 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:8}
execute unless score #p9 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p9 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p5 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p6 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p7 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p8 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p9 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p9 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p10 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p10 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p10 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p10 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:9}
execute unless score #p10 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p10 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p6 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p7 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p8 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p9 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p10 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p10 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p11 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p11 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p11 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p11 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:10}
execute unless score #p11 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p11 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p7 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p8 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p9 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p10 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p11 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p11 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p12 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p12 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p12 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p12 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:11}
execute unless score #p12 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p12 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p8 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p9 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p10 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p11 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p12 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p12 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p13 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p13 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p13 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p13 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:12}
execute unless score #p13 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p13 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p9 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p10 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p11 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p12 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p13 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p13 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p14 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p14 dd_ctx matches 1.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. unless score #p14 dd_ctx matches 1.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. unless score #p14 dd_ctx matches 1.. run function doudizhu:bot/route_group {kind:6,high:13}
execute unless score #p14 dd_ctx matches 1.. run scoreboard players set #p_run dd_ctx 0
execute if score #p14 dd_ctx matches 1.. run scoreboard players add #p_run dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players add #p_groups dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p10 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p11 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p12 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p13 dd_ctx 1
execute if score #p_run dd_ctx matches 5 run scoreboard players remove #p14 dd_ctx 1
execute if score #p_run dd_ctx matches 6.. run scoreboard players remove #p14 dd_ctx 1
execute if score #p_run dd_ctx matches 5.. run scoreboard players operation #q_n dd_ctx = #p_run dd_ctx
execute if score #p_run dd_ctx matches 5.. run scoreboard players set #q_multiplier dd_ctx 1
execute if score #p_run dd_ctx matches 5.. run scoreboard players operation #q_n dd_ctx *= #q_multiplier dd_ctx
execute if score #p_run dd_ctx matches 5.. run function doudizhu:bot/route_group {kind:6,high:14}
