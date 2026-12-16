# 仅保留手牌可能凑齐、且可能跟上上一手的组合；正式提交仍重新验牌。
scoreboard players set #bot_kind1 gd_ctx 0
execute if score @s gd_lastkind matches 0 run scoreboard players set #bot_kind1 gd_ctx 1
execute if score @s gd_lastkind matches 1 run scoreboard players set #bot_kind1 gd_ctx 1
scoreboard players set #bot_kind2 gd_ctx 0
execute if score @s gd_lastkind matches 0 run scoreboard players set #bot_kind2 gd_ctx 1
execute if score @s gd_lastkind matches 2 run scoreboard players set #bot_kind2 gd_ctx 1
scoreboard players set #bot_kind3 gd_ctx 0
execute if score @s gd_lastkind matches 0 run scoreboard players set #bot_kind3 gd_ctx 1
execute if score @s gd_lastkind matches 3 run scoreboard players set #bot_kind3 gd_ctx 1
scoreboard players set #bot_kind4 gd_ctx 0
execute if score @s gd_lastkind matches 0 run scoreboard players set #bot_kind4 gd_ctx 1
execute if score @s gd_lastkind matches 4 run scoreboard players set #bot_kind4 gd_ctx 1
scoreboard players set #bot_kind5 gd_ctx 0
execute if score @s gd_lastkind matches 0 run scoreboard players set #bot_kind5 gd_ctx 1
execute if score @s gd_lastkind matches 5 run scoreboard players set #bot_kind5 gd_ctx 1
scoreboard players set #bot_kind6 gd_ctx 0
execute if score @s gd_lastkind matches 0 run scoreboard players set #bot_kind6 gd_ctx 1
execute if score @s gd_lastkind matches 6 run scoreboard players set #bot_kind6 gd_ctx 1
scoreboard players set #bot_kind7 gd_ctx 1
scoreboard players set #bot_kind8 gd_ctx 1
scoreboard players set #bot_kind9 gd_ctx 1
scoreboard players set #bot_kind10 gd_ctx 1
execute if score @s gd_lastkind matches 9 run scoreboard players set #bot_kind7 gd_ctx 1
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,2]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,2,2]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,2,2,2]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,2,2,2,2]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,2,2,2,2,2]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,2,2,2,2,2,2]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,2,2,2,2,2,2,2]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,3]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,3,3]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,3,3,3]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,3,3,3,3]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,3,3,3,3,3]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,3,3,3,3,3,3]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,3,3,3,3,3,3,3]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,4]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,4,4]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,4,4,4]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,4,4,4,4]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,4,4,4,4,4]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,4,4,4,4,4,4]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,4,4,4,4,4,4,4]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,5]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,5,5]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,5,5,5]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,5,5,5,5]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,5,5,5,5,5]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,5,5,5,5,5,5]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,5,5,5,5,5,5,5]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,6]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,6,6]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,6,6,6]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,6,6,6,6]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,6,6,6,6,6]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,6,6,6,6,6,6]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,6,6,6,6,6,6,6]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,7]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,7,7]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,7,7,7]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,7,7,7,7]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,7,7,7,7,7]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,7,7,7,7,7,7]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,7,7,7,7,7,7,7]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,8]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,8,8]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,8,8,8]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,8,8,8,8]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,8,8,8,8,8]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,8,8,8,8,8,8]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,8,8,8,8,8,8,8]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,9]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,9,9]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,9,9,9]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,9,9,9,9]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,9,9,9,9,9]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,9,9,9,9,9,9]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,9,9,9,9,9,9,9]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,10]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,10,10]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,10,10,10]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,10,10,10,10]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,10,10,10,10,10]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,10,10,10,10,10,10]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,10,10,10,10,10,10,10]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,11]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,11,11]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,11,11,11]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,11,11,11,11]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,11,11,11,11,11]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,11,11,11,11,11,11]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,11,11,11,11,11,11,11]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,12]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,12,12]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,12,12,12]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,12,12,12,12]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,12,12,12,12,12]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,12,12,12,12,12,12]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,12,12,12,12,12,12,12]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,13]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,13,13]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,13,13,13]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,13,13,13,13]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,13,13,13,13,13]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,13,13,13,13,13,13]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,13,13,13,13,13,13,13]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14]}
execute if score #bot_kind3 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 4.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,14]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 5.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,14,14]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 6.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,14,14,14]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 7.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,14,14,14,14]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 8.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,14,14,14,14,14]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 9.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,14,14,14,14,14,14]}
execute if score #bot_kind8 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 10.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,14,14,14,14,14,14,14]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r15 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[15]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[15,15]}
execute if score #bot_kind1 gd_ctx matches 1 if score #bot_r16 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[16]}
execute if score #bot_kind2 gd_ctx matches 1 if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[16,16]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 1.. if score #bot_r3 gd_ctx matches 1.. if score #bot_r4 gd_ctx matches 1.. if score #bot_r5 gd_ctx matches 1.. if score #bot_r14 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,2,3,4,5]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r3 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,2,2,3,3]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,2,2,2]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 1.. if score #bot_r3 gd_ctx matches 1.. if score #bot_r4 gd_ctx matches 1.. if score #bot_r5 gd_ctx matches 1.. if score #bot_r6 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,3,4,5,6]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 1.. if score #bot_r4 gd_ctx matches 1.. if score #bot_r5 gd_ctx matches 1.. if score #bot_r6 gd_ctx matches 1.. if score #bot_r7 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,4,5,6,7]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 1.. if score #bot_r5 gd_ctx matches 1.. if score #bot_r6 gd_ctx matches 1.. if score #bot_r7 gd_ctx matches 1.. if score #bot_r8 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,5,6,7,8]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 1.. if score #bot_r6 gd_ctx matches 1.. if score #bot_r7 gd_ctx matches 1.. if score #bot_r8 gd_ctx matches 1.. if score #bot_r9 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,6,7,8,9]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 1.. if score #bot_r7 gd_ctx matches 1.. if score #bot_r8 gd_ctx matches 1.. if score #bot_r9 gd_ctx matches 1.. if score #bot_r10 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,7,8,9,10]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 1.. if score #bot_r8 gd_ctx matches 1.. if score #bot_r9 gd_ctx matches 1.. if score #bot_r10 gd_ctx matches 1.. if score #bot_r11 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,8,9,10,11]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 1.. if score #bot_r9 gd_ctx matches 1.. if score #bot_r10 gd_ctx matches 1.. if score #bot_r11 gd_ctx matches 1.. if score #bot_r12 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,9,10,11,12]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 1.. if score #bot_r10 gd_ctx matches 1.. if score #bot_r11 gd_ctx matches 1.. if score #bot_r12 gd_ctx matches 1.. if score #bot_r13 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,10,11,12,13]}
execute if score #bot_kind7 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 1.. if score #bot_r11 gd_ctx matches 1.. if score #bot_r12 gd_ctx matches 1.. if score #bot_r13 gd_ctx matches 1.. if score #bot_r14 gd_ctx matches 1.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,11,12,13,14]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r3 gd_ctx matches 2.. if score #bot_r4 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,3,3,4,4]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r4 gd_ctx matches 2.. if score #bot_r5 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,4,4,5,5]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r5 gd_ctx matches 2.. if score #bot_r6 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,5,5,6,6]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r6 gd_ctx matches 2.. if score #bot_r7 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,6,6,7,7]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r7 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,7,7,8,8]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,8,8,9,9]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,9,9,10,10]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,10,10,11,11]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,11,11,12,12]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,12,12,13,13]}
execute if score #bot_kind5 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,13,13,14,14]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r3 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,3,3,3]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r4 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,4,4,4]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r5 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,5,5,5]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r6 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,6,6,6]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r7 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,7,7,7]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,8,8,8]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,9,9,9]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,10,10,10]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,11,11,11]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,12,12,12]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,13,13,13]}
execute if score #bot_kind6 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,14,14,14]}
execute if score #bot_kind10 gd_ctx matches 1 if score #bot_r15 gd_ctx matches 2.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[15,15,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r3 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r4 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r5 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r6 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r7 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[2,2,2,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r3 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r4 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r5 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r6 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r7 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[3,3,3,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r4 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r4 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r5 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r6 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r7 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[4,4,4,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r5 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r5 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r5 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r6 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r7 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[5,5,5,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r6 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r6 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r6 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r6 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r7 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[6,6,6,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r7 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r7 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r7 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r7 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r7 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r8 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[7,7,7,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r8 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r9 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[8,8,8,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. if score #bot_r9 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r10 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[9,9,9,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 2.. if score #bot_r10 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. if score #bot_r11 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[10,10,10,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 2.. if score #bot_r11 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 3.. if score #bot_r12 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[11,11,11,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 2.. if score #bot_r12 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 3.. if score #bot_r13 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[12,12,12,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 2.. if score #bot_r13 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 3.. if score #bot_r14 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,14,14]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[13,13,13,16,16]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r2 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,2,2]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r3 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,3,3]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r4 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,4,4]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r5 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,5,5]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r6 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,6,6]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r7 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,7,7]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r8 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,8,8]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r9 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,9,9]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r10 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,10,10]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r11 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,11,11]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r12 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,12,12]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r13 gd_ctx matches 2.. if score #bot_r14 gd_ctx matches 3.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,13,13]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 3.. if score #bot_r15 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,15,15]}
execute if score #bot_kind4 gd_ctx matches 1 if score #bot_r14 gd_ctx matches 3.. if score #bot_r16 gd_ctx matches 2.. run data modify entity @s data.guandan.bot.todo append value {"ranks":[14,14,14,16,16]}
