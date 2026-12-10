# Evaluate the hand AFTER each candidate; do not mutate the real hand.
scoreboard players set #shape_groups dd_ctx 0
scoreboard players set #shape_single_run dd_ctx 0
scoreboard players set #shape_pair_run dd_ctx 0
scoreboard players set #shape_triples dd_ctx 0
scoreboard players set #shape_wings dd_ctx 0
scoreboard players operation #left3 dd_ctx = #have3 dd_ctx
scoreboard players operation #left3 dd_ctx -= #r3 dd_ctx
execute if score #left3 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left3 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left3 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left3 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left3 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left3 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left3 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left4 dd_ctx = #have4 dd_ctx
scoreboard players operation #left4 dd_ctx -= #r4 dd_ctx
execute if score #left4 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left4 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left4 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left4 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left4 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left4 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left4 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left5 dd_ctx = #have5 dd_ctx
scoreboard players operation #left5 dd_ctx -= #r5 dd_ctx
execute if score #left5 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left5 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left5 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left5 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left5 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left5 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left5 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left6 dd_ctx = #have6 dd_ctx
scoreboard players operation #left6 dd_ctx -= #r6 dd_ctx
execute if score #left6 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left6 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left6 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left6 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left6 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left6 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left6 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left7 dd_ctx = #have7 dd_ctx
scoreboard players operation #left7 dd_ctx -= #r7 dd_ctx
execute if score #left7 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left7 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left7 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left7 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left7 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left7 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left7 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left8 dd_ctx = #have8 dd_ctx
scoreboard players operation #left8 dd_ctx -= #r8 dd_ctx
execute if score #left8 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left8 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left8 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left8 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left8 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left8 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left8 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left9 dd_ctx = #have9 dd_ctx
scoreboard players operation #left9 dd_ctx -= #r9 dd_ctx
execute if score #left9 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left9 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left9 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left9 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left9 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left9 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left9 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left10 dd_ctx = #have10 dd_ctx
scoreboard players operation #left10 dd_ctx -= #r10 dd_ctx
execute if score #left10 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left10 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left10 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left10 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left10 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left10 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left10 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left11 dd_ctx = #have11 dd_ctx
scoreboard players operation #left11 dd_ctx -= #r11 dd_ctx
execute if score #left11 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left11 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left11 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left11 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left11 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left11 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left11 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left12 dd_ctx = #have12 dd_ctx
scoreboard players operation #left12 dd_ctx -= #r12 dd_ctx
execute if score #left12 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left12 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left12 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left12 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left12 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left12 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left12 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left13 dd_ctx = #have13 dd_ctx
scoreboard players operation #left13 dd_ctx -= #r13 dd_ctx
execute if score #left13 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left13 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left13 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left13 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left13 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left13 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left13 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left14 dd_ctx = #have14 dd_ctx
scoreboard players operation #left14 dd_ctx -= #r14 dd_ctx
execute if score #left14 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left14 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left14 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
execute unless score #left14 dd_ctx matches 1 run scoreboard players set #shape_single_run dd_ctx 0
execute if score #left14 dd_ctx matches 1 run scoreboard players add #shape_single_run dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_groups dd_ctx 4
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_single_run dd_ctx matches 5 run scoreboard players remove #shape_wings dd_ctx 5
execute if score #shape_single_run dd_ctx matches 6.. run scoreboard players remove #shape_wings dd_ctx 1
execute unless score #left14 dd_ctx matches 2 run scoreboard players set #shape_pair_run dd_ctx 0
execute if score #left14 dd_ctx matches 2 run scoreboard players add #shape_pair_run dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_groups dd_ctx 2
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_groups dd_ctx 1
execute if score #shape_pair_run dd_ctx matches 3 run scoreboard players remove #shape_wings dd_ctx 3
execute if score #shape_pair_run dd_ctx matches 4.. run scoreboard players remove #shape_wings dd_ctx 1
scoreboard players operation #left15 dd_ctx = #have15 dd_ctx
scoreboard players operation #left15 dd_ctx -= #r15 dd_ctx
execute if score #left15 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left15 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left15 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
scoreboard players operation #left16 dd_ctx = #have16 dd_ctx
scoreboard players operation #left16 dd_ctx -= #r16 dd_ctx
execute if score #left16 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left16 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left16 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
scoreboard players operation #left17 dd_ctx = #have17 dd_ctx
scoreboard players operation #left17 dd_ctx -= #r17 dd_ctx
execute if score #left17 dd_ctx matches 1.. run scoreboard players add #shape_groups dd_ctx 1
execute if score #left17 dd_ctx matches 3 run scoreboard players add #shape_triples dd_ctx 1
execute if score #left17 dd_ctx matches 1..2 run scoreboard players add #shape_wings dd_ctx 1
scoreboard players operation #shape_triples dd_ctx < #shape_wings dd_ctx
scoreboard players operation #shape_groups dd_ctx -= #shape_triples dd_ctx
scoreboard players set #shape_weight dd_ctx 14
scoreboard players operation #shape_groups dd_ctx *= #shape_weight dd_ctx
scoreboard players operation #bot_cost dd_ctx += #shape_groups dd_ctx
