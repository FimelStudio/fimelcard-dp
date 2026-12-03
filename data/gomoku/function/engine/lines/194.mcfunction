execute unless score #b194 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:193,s1:192,s2:191,s3:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:195,s1:196,s2:197,s3:198,s4:199,s5:200,s6:201,s7:202,s8:203,s9:204,s10:205,s11:206,s12:207,s13:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[194]} run data modify entity @s data.gomoku.win append value 194
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:193,s1:192,s2:191,s3:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:195,s1:196,s2:197,s3:198,s4:199,s5:200,s6:201,s7:202,s8:203,s9:204,s10:205,s11:206,s12:207,s13:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:175,s1:156,s2:137,s3:118,s4:99,s5:80,s6:61,s7:42,s8:23,s9:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:213,s1:232,s2:251,s3:270,s4:289,s5:308,s6:327,s7:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[194]} run data modify entity @s data.gomoku.win append value 194
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:175,s1:156,s2:137,s3:118,s4:99,s5:80,s6:61,s7:42,s8:23,s9:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:213,s1:232,s2:251,s3:270,s4:289,s5:308,s6:327,s7:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:174,s1:154,s2:134,s3:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:214,s1:234,s2:254,s3:274,s4:294,s5:314,s6:334,s7:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[194]} run data modify entity @s data.gomoku.win append value 194
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:174,s1:154,s2:134,s3:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:214,s1:234,s2:254,s3:274,s4:294,s5:314,s6:334,s7:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:212,s1:230,s2:248,s3:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:176,s1:158,s2:140,s3:122,s4:104,s5:86,s6:68,s7:50,s8:32,s9:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[194]} run data modify entity @s data.gomoku.win append value 194
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:212,s1:230,s2:248,s3:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:176,s1:158,s2:140,s3:122,s4:104,s5:86,s6:68,s7:50,s8:32,s9:14}
