execute unless score #b68 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:67,s1:66,s2:65,s3:64,s4:63,s5:62,s6:61,s7:60,s8:59,s9:58,s10:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:69,s1:70,s2:71,s3:72,s4:73,s5:74,s6:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[68]} run data modify entity @s data.gomoku.win append value 68
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:67,s1:66,s2:65,s3:64,s4:63,s5:62,s6:61,s7:60,s8:59,s9:58,s10:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:69,s1:70,s2:71,s3:72,s4:73,s5:74,s6:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:49,s1:30,s2:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:87,s1:106,s2:125,s3:144,s4:163,s5:182,s6:201,s7:220,s8:239,s9:258,s10:277,s11:296,s12:315,s13:334,s14:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[68]} run data modify entity @s data.gomoku.win append value 68
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:49,s1:30,s2:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:87,s1:106,s2:125,s3:144,s4:163,s5:182,s6:201,s7:220,s8:239,s9:258,s10:277,s11:296,s12:315,s13:334,s14:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:48,s1:28,s2:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:88,s1:108,s2:128,s3:148,s4:168,s5:188,s6:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[68]} run data modify entity @s data.gomoku.win append value 68
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:48,s1:28,s2:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:88,s1:108,s2:128,s3:148,s4:168,s5:188,s6:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:86,s1:104,s2:122,s3:140,s4:158,s5:176,s6:194,s7:212,s8:230,s9:248,s10:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:50,s1:32,s2:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[68]} run data modify entity @s data.gomoku.win append value 68
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:86,s1:104,s2:122,s3:140,s4:158,s5:176,s6:194,s7:212,s8:230,s9:248,s10:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:50,s1:32,s2:14}
