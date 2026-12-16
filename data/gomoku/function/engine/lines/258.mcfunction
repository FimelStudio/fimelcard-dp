execute unless score #b258 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:257,s1:256,s2:255,s3:254,s4:253,s5:252,s6:251,s7:250,s8:249,s9:248,s10:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:259,s1:260,s2:261,s3:262,s4:263,s5:264,s6:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[258]} run data modify entity @s data.gomoku.win append value 258
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:257,s1:256,s2:255,s3:254,s4:253,s5:252,s6:251,s7:250,s8:249,s9:248,s10:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:259,s1:260,s2:261,s3:262,s4:263,s5:264,s6:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:239,s1:220,s2:201,s3:182,s4:163,s5:144,s6:125,s7:106,s8:87,s9:68,s10:49,s11:30,s12:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:277,s1:296,s2:315,s3:334,s4:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[258]} run data modify entity @s data.gomoku.win append value 258
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:239,s1:220,s2:201,s3:182,s4:163,s5:144,s6:125,s7:106,s8:87,s9:68,s10:49,s11:30,s12:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:277,s1:296,s2:315,s3:334,s4:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:238,s1:218,s2:198,s3:178,s4:158,s5:138,s6:118,s7:98,s8:78,s9:58,s10:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:278,s1:298,s2:318,s3:338,s4:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[258]} run data modify entity @s data.gomoku.win append value 258
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:238,s1:218,s2:198,s3:178,s4:158,s5:138,s6:118,s7:98,s8:78,s9:58,s10:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:278,s1:298,s2:318,s3:338,s4:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:276,s1:294,s2:312,s3:330,s4:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:240,s1:222,s2:204,s3:186,s4:168,s5:150,s6:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[258]} run data modify entity @s data.gomoku.win append value 258
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:276,s1:294,s2:312,s3:330,s4:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:240,s1:222,s2:204,s3:186,s4:168,s5:150,s6:132}
