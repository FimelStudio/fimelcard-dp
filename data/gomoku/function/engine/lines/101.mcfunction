execute unless score #b101 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:100,s1:99,s2:98,s3:97,s4:96,s5:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:102,s1:103,s2:104,s3:105,s4:106,s5:107,s6:108,s7:109,s8:110,s9:111,s10:112,s11:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[101]} run data modify entity @s data.gomoku.win append value 101
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:100,s1:99,s2:98,s3:97,s4:96,s5:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:102,s1:103,s2:104,s3:105,s4:106,s5:107,s6:108,s7:109,s8:110,s9:111,s10:112,s11:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:82,s1:63,s2:44,s3:25,s4:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:120,s1:139,s2:158,s3:177,s4:196,s5:215,s6:234,s7:253,s8:272,s9:291,s10:310,s11:329,s12:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[101]} run data modify entity @s data.gomoku.win append value 101
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:82,s1:63,s2:44,s3:25,s4:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:120,s1:139,s2:158,s3:177,s4:196,s5:215,s6:234,s7:253,s8:272,s9:291,s10:310,s11:329,s12:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:81,s1:61,s2:41,s3:21,s4:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:121,s1:141,s2:161,s3:181,s4:201,s5:221,s6:241,s7:261,s8:281,s9:301,s10:321,s11:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[101]} run data modify entity @s data.gomoku.win append value 101
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:81,s1:61,s2:41,s3:21,s4:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:121,s1:141,s2:161,s3:181,s4:201,s5:221,s6:241,s7:261,s8:281,s9:301,s10:321,s11:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:119,s1:137,s2:155,s3:173,s4:191,s5:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:83,s1:65,s2:47,s3:29,s4:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[101]} run data modify entity @s data.gomoku.win append value 101
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:119,s1:137,s2:155,s3:173,s4:191,s5:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:83,s1:65,s2:47,s3:29,s4:11}
