execute unless score #b104 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:103,s1:102,s2:101,s3:100,s4:99,s5:98,s6:97,s7:96,s8:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:105,s1:106,s2:107,s3:108,s4:109,s5:110,s6:111,s7:112,s8:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[104]} run data modify entity @s data.gomoku.win append value 104
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:103,s1:102,s2:101,s3:100,s4:99,s5:98,s6:97,s7:96,s8:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:105,s1:106,s2:107,s3:108,s4:109,s5:110,s6:111,s7:112,s8:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:85,s1:66,s2:47,s3:28,s4:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:123,s1:142,s2:161,s3:180,s4:199,s5:218,s6:237,s7:256,s8:275,s9:294,s10:313,s11:332,s12:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[104]} run data modify entity @s data.gomoku.win append value 104
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:85,s1:66,s2:47,s3:28,s4:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:123,s1:142,s2:161,s3:180,s4:199,s5:218,s6:237,s7:256,s8:275,s9:294,s10:313,s11:332,s12:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:84,s1:64,s2:44,s3:24,s4:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:124,s1:144,s2:164,s3:184,s4:204,s5:224,s6:244,s7:264,s8:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[104]} run data modify entity @s data.gomoku.win append value 104
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:84,s1:64,s2:44,s3:24,s4:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:124,s1:144,s2:164,s3:184,s4:204,s5:224,s6:244,s7:264,s8:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:122,s1:140,s2:158,s3:176,s4:194,s5:212,s6:230,s7:248,s8:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:86,s1:68,s2:50,s3:32,s4:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[104]} run data modify entity @s data.gomoku.win append value 104
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:122,s1:140,s2:158,s3:176,s4:194,s5:212,s6:230,s7:248,s8:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:86,s1:68,s2:50,s3:32,s4:14}
