execute unless score #b49 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:48,s1:47,s2:46,s3:45,s4:44,s5:43,s6:42,s7:41,s8:40,s9:39,s10:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:50,s1:51,s2:52,s3:53,s4:54,s5:55,s6:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[49]} run data modify entity @s data.gomoku.win append value 49
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:48,s1:47,s2:46,s3:45,s4:44,s5:43,s6:42,s7:41,s8:40,s9:39,s10:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:50,s1:51,s2:52,s3:53,s4:54,s5:55,s6:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:30,s1:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:68,s1:87,s2:106,s3:125,s4:144,s5:163,s6:182,s7:201,s8:220,s9:239,s10:258,s11:277,s12:296,s13:315,s14:334,s15:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[49]} run data modify entity @s data.gomoku.win append value 49
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:30,s1:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:68,s1:87,s2:106,s3:125,s4:144,s5:163,s6:182,s7:201,s8:220,s9:239,s10:258,s11:277,s12:296,s13:315,s14:334,s15:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:29,s1:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:69,s1:89,s2:109,s3:129,s4:149,s5:169,s6:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[49]} run data modify entity @s data.gomoku.win append value 49
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:29,s1:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:69,s1:89,s2:109,s3:129,s4:149,s5:169,s6:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:67,s1:85,s2:103,s3:121,s4:139,s5:157,s6:175,s7:193,s8:211,s9:229,s10:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:31,s1:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[49]} run data modify entity @s data.gomoku.win append value 49
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:67,s1:85,s2:103,s3:121,s4:139,s5:157,s6:175,s7:193,s8:211,s9:229,s10:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:31,s1:13}
