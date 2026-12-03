execute unless score #b356 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:355,s1:354,s2:353,s3:352,s4:351,s5:350,s6:349,s7:348,s8:347,s9:346,s10:345,s11:344,s12:343,s13:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:357,s1:358,s2:359,s3:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[356]} run data modify entity @s data.gomoku.win append value 356
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:355,s1:354,s2:353,s3:352,s4:351,s5:350,s6:349,s7:348,s8:347,s9:346,s10:345,s11:344,s12:343,s13:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:357,s1:358,s2:359,s3:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:337,s1:318,s2:299,s3:280,s4:261,s5:242,s6:223,s7:204,s8:185,s9:166,s10:147,s11:128,s12:109,s13:90,s14:71,s15:52,s16:33,s17:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[356]} run data modify entity @s data.gomoku.win append value 356
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:337,s1:318,s2:299,s3:280,s4:261,s5:242,s6:223,s7:204,s8:185,s9:166,s10:147,s11:128,s12:109,s13:90,s14:71,s15:52,s16:33,s17:14}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:336,s1:316,s2:296,s3:276,s4:256,s5:236,s6:216,s7:196,s8:176,s9:156,s10:136,s11:116,s12:96,s13:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[356]} run data modify entity @s data.gomoku.win append value 356
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:336,s1:316,s2:296,s3:276,s4:256,s5:236,s6:216,s7:196,s8:176,s9:156,s10:136,s11:116,s12:96,s13:76}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:338,s1:320,s2:302,s3:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[356]} run data modify entity @s data.gomoku.win append value 356
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:338,s1:320,s2:302,s3:284}
