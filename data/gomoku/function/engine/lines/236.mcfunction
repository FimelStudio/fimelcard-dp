execute unless score #b236 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:235,s1:234,s2:233,s3:232,s4:231,s5:230,s6:229,s7:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:237,s1:238,s2:239,s3:240,s4:241,s5:242,s6:243,s7:244,s8:245,s9:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[236]} run data modify entity @s data.gomoku.win append value 236
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:235,s1:234,s2:233,s3:232,s4:231,s5:230,s6:229,s7:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:237,s1:238,s2:239,s3:240,s4:241,s5:242,s6:243,s7:244,s8:245,s9:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:217,s1:198,s2:179,s3:160,s4:141,s5:122,s6:103,s7:84,s8:65,s9:46,s10:27,s11:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:255,s1:274,s2:293,s3:312,s4:331,s5:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[236]} run data modify entity @s data.gomoku.win append value 236
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:217,s1:198,s2:179,s3:160,s4:141,s5:122,s6:103,s7:84,s8:65,s9:46,s10:27,s11:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:255,s1:274,s2:293,s3:312,s4:331,s5:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:216,s1:196,s2:176,s3:156,s4:136,s5:116,s6:96,s7:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:256,s1:276,s2:296,s3:316,s4:336,s5:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[236]} run data modify entity @s data.gomoku.win append value 236
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:216,s1:196,s2:176,s3:156,s4:136,s5:116,s6:96,s7:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:256,s1:276,s2:296,s3:316,s4:336,s5:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:254,s1:272,s2:290,s3:308,s4:326,s5:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:218,s1:200,s2:182,s3:164,s4:146,s5:128,s6:110,s7:92,s8:74,s9:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[236]} run data modify entity @s data.gomoku.win append value 236
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:254,s1:272,s2:290,s3:308,s4:326,s5:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:218,s1:200,s2:182,s3:164,s4:146,s5:128,s6:110,s7:92,s8:74,s9:56}
