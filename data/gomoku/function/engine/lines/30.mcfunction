execute unless score #b30 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:29,s1:28,s2:27,s3:26,s4:25,s5:24,s6:23,s7:22,s8:21,s9:20,s10:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:31,s1:32,s2:33,s3:34,s4:35,s5:36,s6:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[30]} run data modify entity @s data.gomoku.win append value 30
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:29,s1:28,s2:27,s3:26,s4:25,s5:24,s6:23,s7:22,s8:21,s9:20,s10:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:31,s1:32,s2:33,s3:34,s4:35,s5:36,s6:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:49,s1:68,s2:87,s3:106,s4:125,s5:144,s6:163,s7:182,s8:201,s9:220,s10:239,s11:258,s12:277,s13:296,s14:315,s15:334,s16:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[30]} run data modify entity @s data.gomoku.win append value 30
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:49,s1:68,s2:87,s3:106,s4:125,s5:144,s6:163,s7:182,s8:201,s9:220,s10:239,s11:258,s12:277,s13:296,s14:315,s15:334,s16:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:50,s1:70,s2:90,s3:110,s4:130,s5:150,s6:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[30]} run data modify entity @s data.gomoku.win append value 30
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:50,s1:70,s2:90,s3:110,s4:130,s5:150,s6:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:48,s1:66,s2:84,s3:102,s4:120,s5:138,s6:156,s7:174,s8:192,s9:210,s10:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[30]} run data modify entity @s data.gomoku.win append value 30
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:48,s1:66,s2:84,s3:102,s4:120,s5:138,s6:156,s7:174,s8:192,s9:210,s10:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:12}
