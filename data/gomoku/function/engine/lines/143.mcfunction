execute unless score #b143 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:142,s1:141,s2:140,s3:139,s4:138,s5:137,s6:136,s7:135,s8:134,s9:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:144,s1:145,s2:146,s3:147,s4:148,s5:149,s6:150,s7:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[143]} run data modify entity @s data.gomoku.win append value 143
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:142,s1:141,s2:140,s3:139,s4:138,s5:137,s6:136,s7:135,s8:134,s9:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:144,s1:145,s2:146,s3:147,s4:148,s5:149,s6:150,s7:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:124,s1:105,s2:86,s3:67,s4:48,s5:29,s6:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:162,s1:181,s2:200,s3:219,s4:238,s5:257,s6:276,s7:295,s8:314,s9:333,s10:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[143]} run data modify entity @s data.gomoku.win append value 143
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:124,s1:105,s2:86,s3:67,s4:48,s5:29,s6:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:162,s1:181,s2:200,s3:219,s4:238,s5:257,s6:276,s7:295,s8:314,s9:333,s10:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:123,s1:103,s2:83,s3:63,s4:43,s5:23,s6:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:163,s1:183,s2:203,s3:223,s4:243,s5:263,s6:283,s7:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[143]} run data modify entity @s data.gomoku.win append value 143
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:123,s1:103,s2:83,s3:63,s4:43,s5:23,s6:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:163,s1:183,s2:203,s3:223,s4:243,s5:263,s6:283,s7:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:161,s1:179,s2:197,s3:215,s4:233,s5:251,s6:269,s7:287,s8:305,s9:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:125,s1:107,s2:89,s3:71,s4:53,s5:35,s6:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[143]} run data modify entity @s data.gomoku.win append value 143
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:161,s1:179,s2:197,s3:215,s4:233,s5:251,s6:269,s7:287,s8:305,s9:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:125,s1:107,s2:89,s3:71,s4:53,s5:35,s6:17}
