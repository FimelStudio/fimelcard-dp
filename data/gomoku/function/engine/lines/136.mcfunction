execute unless score #b136 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:135,s1:134,s2:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:137,s1:138,s2:139,s3:140,s4:141,s5:142,s6:143,s7:144,s8:145,s9:146,s10:147,s11:148,s12:149,s13:150,s14:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[136]} run data modify entity @s data.gomoku.win append value 136
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:135,s1:134,s2:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:137,s1:138,s2:139,s3:140,s4:141,s5:142,s6:143,s7:144,s8:145,s9:146,s10:147,s11:148,s12:149,s13:150,s14:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:117,s1:98,s2:79,s3:60,s4:41,s5:22,s6:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:155,s1:174,s2:193,s3:212,s4:231,s5:250,s6:269,s7:288,s8:307,s9:326,s10:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[136]} run data modify entity @s data.gomoku.win append value 136
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:117,s1:98,s2:79,s3:60,s4:41,s5:22,s6:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:155,s1:174,s2:193,s3:212,s4:231,s5:250,s6:269,s7:288,s8:307,s9:326,s10:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:116,s1:96,s2:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:156,s1:176,s2:196,s3:216,s4:236,s5:256,s6:276,s7:296,s8:316,s9:336,s10:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[136]} run data modify entity @s data.gomoku.win append value 136
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:116,s1:96,s2:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:156,s1:176,s2:196,s3:216,s4:236,s5:256,s6:276,s7:296,s8:316,s9:336,s10:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:154,s1:172,s2:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:118,s1:100,s2:82,s3:64,s4:46,s5:28,s6:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[136]} run data modify entity @s data.gomoku.win append value 136
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:154,s1:172,s2:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:118,s1:100,s2:82,s3:64,s4:46,s5:28,s6:10}
