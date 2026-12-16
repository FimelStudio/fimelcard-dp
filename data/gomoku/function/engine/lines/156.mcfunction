execute unless score #b156 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:155,s1:154,s2:153,s3:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:157,s1:158,s2:159,s3:160,s4:161,s5:162,s6:163,s7:164,s8:165,s9:166,s10:167,s11:168,s12:169,s13:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[156]} run data modify entity @s data.gomoku.win append value 156
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:155,s1:154,s2:153,s3:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:157,s1:158,s2:159,s3:160,s4:161,s5:162,s6:163,s7:164,s8:165,s9:166,s10:167,s11:168,s12:169,s13:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:137,s1:118,s2:99,s3:80,s4:61,s5:42,s6:23,s7:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:175,s1:194,s2:213,s3:232,s4:251,s5:270,s6:289,s7:308,s8:327,s9:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[156]} run data modify entity @s data.gomoku.win append value 156
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:137,s1:118,s2:99,s3:80,s4:61,s5:42,s6:23,s7:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:175,s1:194,s2:213,s3:232,s4:251,s5:270,s6:289,s7:308,s8:327,s9:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:136,s1:116,s2:96,s3:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:176,s1:196,s2:216,s3:236,s4:256,s5:276,s6:296,s7:316,s8:336,s9:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[156]} run data modify entity @s data.gomoku.win append value 156
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:136,s1:116,s2:96,s3:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:176,s1:196,s2:216,s3:236,s4:256,s5:276,s6:296,s7:316,s8:336,s9:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:174,s1:192,s2:210,s3:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:138,s1:120,s2:102,s3:84,s4:66,s5:48,s6:30,s7:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[156]} run data modify entity @s data.gomoku.win append value 156
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:174,s1:192,s2:210,s3:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:138,s1:120,s2:102,s3:84,s4:66,s5:48,s6:30,s7:12}
