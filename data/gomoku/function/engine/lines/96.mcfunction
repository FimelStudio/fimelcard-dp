execute unless score #b96 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:97,s1:98,s2:99,s3:100,s4:101,s5:102,s6:103,s7:104,s8:105,s9:106,s10:107,s11:108,s12:109,s13:110,s14:111,s15:112,s16:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[96]} run data modify entity @s data.gomoku.win append value 96
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:97,s1:98,s2:99,s3:100,s4:101,s5:102,s6:103,s7:104,s8:105,s9:106,s10:107,s11:108,s12:109,s13:110,s14:111,s15:112,s16:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:77,s1:58,s2:39,s3:20,s4:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:115,s1:134,s2:153,s3:172,s4:191,s5:210,s6:229,s7:248,s8:267,s9:286,s10:305,s11:324,s12:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[96]} run data modify entity @s data.gomoku.win append value 96
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:77,s1:58,s2:39,s3:20,s4:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:115,s1:134,s2:153,s3:172,s4:191,s5:210,s6:229,s7:248,s8:267,s9:286,s10:305,s11:324,s12:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:116,s1:136,s2:156,s3:176,s4:196,s5:216,s6:236,s7:256,s8:276,s9:296,s10:316,s11:336,s12:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[96]} run data modify entity @s data.gomoku.win append value 96
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:116,s1:136,s2:156,s3:176,s4:196,s5:216,s6:236,s7:256,s8:276,s9:296,s10:316,s11:336,s12:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:78,s1:60,s2:42,s3:24,s4:6}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[96]} run data modify entity @s data.gomoku.win append value 96
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:78,s1:60,s2:42,s3:24,s4:6}
