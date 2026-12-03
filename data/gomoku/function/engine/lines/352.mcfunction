execute unless score #b352 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:351,s1:350,s2:349,s3:348,s4:347,s5:346,s6:345,s7:344,s8:343,s9:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:353,s1:354,s2:355,s3:356,s4:357,s5:358,s6:359,s7:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[352]} run data modify entity @s data.gomoku.win append value 352
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:351,s1:350,s2:349,s3:348,s4:347,s5:346,s6:345,s7:344,s8:343,s9:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:353,s1:354,s2:355,s3:356,s4:357,s5:358,s6:359,s7:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:333,s1:314,s2:295,s3:276,s4:257,s5:238,s6:219,s7:200,s8:181,s9:162,s10:143,s11:124,s12:105,s13:86,s14:67,s15:48,s16:29,s17:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[352]} run data modify entity @s data.gomoku.win append value 352
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:333,s1:314,s2:295,s3:276,s4:257,s5:238,s6:219,s7:200,s8:181,s9:162,s10:143,s11:124,s12:105,s13:86,s14:67,s15:48,s16:29,s17:10}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:332,s1:312,s2:292,s3:272,s4:252,s5:232,s6:212,s7:192,s8:172,s9:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[352]} run data modify entity @s data.gomoku.win append value 352
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:332,s1:312,s2:292,s3:272,s4:252,s5:232,s6:212,s7:192,s8:172,s9:152}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:334,s1:316,s2:298,s3:280,s4:262,s5:244,s6:226,s7:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[352]} run data modify entity @s data.gomoku.win append value 352
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:334,s1:316,s2:298,s3:280,s4:262,s5:244,s6:226,s7:208}
