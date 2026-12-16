execute unless score #b106 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:105,s1:104,s2:103,s3:102,s4:101,s5:100,s6:99,s7:98,s8:97,s9:96,s10:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:107,s1:108,s2:109,s3:110,s4:111,s5:112,s6:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[106]} run data modify entity @s data.gomoku.win append value 106
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:105,s1:104,s2:103,s3:102,s4:101,s5:100,s6:99,s7:98,s8:97,s9:96,s10:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:107,s1:108,s2:109,s3:110,s4:111,s5:112,s6:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:87,s1:68,s2:49,s3:30,s4:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:125,s1:144,s2:163,s3:182,s4:201,s5:220,s6:239,s7:258,s8:277,s9:296,s10:315,s11:334,s12:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[106]} run data modify entity @s data.gomoku.win append value 106
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:87,s1:68,s2:49,s3:30,s4:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:125,s1:144,s2:163,s3:182,s4:201,s5:220,s6:239,s7:258,s8:277,s9:296,s10:315,s11:334,s12:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:86,s1:66,s2:46,s3:26,s4:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:126,s1:146,s2:166,s3:186,s4:206,s5:226,s6:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[106]} run data modify entity @s data.gomoku.win append value 106
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:86,s1:66,s2:46,s3:26,s4:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:126,s1:146,s2:166,s3:186,s4:206,s5:226,s6:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:124,s1:142,s2:160,s3:178,s4:196,s5:214,s6:232,s7:250,s8:268,s9:286,s10:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:88,s1:70,s2:52,s3:34,s4:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[106]} run data modify entity @s data.gomoku.win append value 106
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:124,s1:142,s2:160,s3:178,s4:196,s5:214,s6:232,s7:250,s8:268,s9:286,s10:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:88,s1:70,s2:52,s3:34,s4:16}
