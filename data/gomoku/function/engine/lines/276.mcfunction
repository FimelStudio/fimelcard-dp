execute unless score #b276 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:275,s1:274,s2:273,s3:272,s4:271,s5:270,s6:269,s7:268,s8:267,s9:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:277,s1:278,s2:279,s3:280,s4:281,s5:282,s6:283,s7:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[276]} run data modify entity @s data.gomoku.win append value 276
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:275,s1:274,s2:273,s3:272,s4:271,s5:270,s6:269,s7:268,s8:267,s9:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:277,s1:278,s2:279,s3:280,s4:281,s5:282,s6:283,s7:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:257,s1:238,s2:219,s3:200,s4:181,s5:162,s6:143,s7:124,s8:105,s9:86,s10:67,s11:48,s12:29,s13:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:295,s1:314,s2:333,s3:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[276]} run data modify entity @s data.gomoku.win append value 276
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:257,s1:238,s2:219,s3:200,s4:181,s5:162,s6:143,s7:124,s8:105,s9:86,s10:67,s11:48,s12:29,s13:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:295,s1:314,s2:333,s3:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:256,s1:236,s2:216,s3:196,s4:176,s5:156,s6:136,s7:116,s8:96,s9:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:296,s1:316,s2:336,s3:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[276]} run data modify entity @s data.gomoku.win append value 276
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:256,s1:236,s2:216,s3:196,s4:176,s5:156,s6:136,s7:116,s8:96,s9:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:296,s1:316,s2:336,s3:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:294,s1:312,s2:330,s3:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:258,s1:240,s2:222,s3:204,s4:186,s5:168,s6:150,s7:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[276]} run data modify entity @s data.gomoku.win append value 276
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:294,s1:312,s2:330,s3:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:258,s1:240,s2:222,s3:204,s4:186,s5:168,s6:150,s7:132}
