execute unless score #b296 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:295,s1:294,s2:293,s3:292,s4:291,s5:290,s6:289,s7:288,s8:287,s9:286,s10:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:297,s1:298,s2:299,s3:300,s4:301,s5:302,s6:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[296]} run data modify entity @s data.gomoku.win append value 296
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:295,s1:294,s2:293,s3:292,s4:291,s5:290,s6:289,s7:288,s8:287,s9:286,s10:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:297,s1:298,s2:299,s3:300,s4:301,s5:302,s6:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:277,s1:258,s2:239,s3:220,s4:201,s5:182,s6:163,s7:144,s8:125,s9:106,s10:87,s11:68,s12:49,s13:30,s14:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:315,s1:334,s2:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[296]} run data modify entity @s data.gomoku.win append value 296
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:277,s1:258,s2:239,s3:220,s4:201,s5:182,s6:163,s7:144,s8:125,s9:106,s10:87,s11:68,s12:49,s13:30,s14:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:315,s1:334,s2:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:276,s1:256,s2:236,s3:216,s4:196,s5:176,s6:156,s7:136,s8:116,s9:96,s10:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:316,s1:336,s2:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[296]} run data modify entity @s data.gomoku.win append value 296
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:276,s1:256,s2:236,s3:216,s4:196,s5:176,s6:156,s7:136,s8:116,s9:96,s10:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:316,s1:336,s2:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:314,s1:332,s2:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:278,s1:260,s2:242,s3:224,s4:206,s5:188,s6:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[296]} run data modify entity @s data.gomoku.win append value 296
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:314,s1:332,s2:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:278,s1:260,s2:242,s3:224,s4:206,s5:188,s6:170}
