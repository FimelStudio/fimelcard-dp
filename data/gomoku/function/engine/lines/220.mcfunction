execute unless score #b220 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:219,s1:218,s2:217,s3:216,s4:215,s5:214,s6:213,s7:212,s8:211,s9:210,s10:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:221,s1:222,s2:223,s3:224,s4:225,s5:226,s6:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[220]} run data modify entity @s data.gomoku.win append value 220
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:219,s1:218,s2:217,s3:216,s4:215,s5:214,s6:213,s7:212,s8:211,s9:210,s10:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:221,s1:222,s2:223,s3:224,s4:225,s5:226,s6:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:201,s1:182,s2:163,s3:144,s4:125,s5:106,s6:87,s7:68,s8:49,s9:30,s10:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:239,s1:258,s2:277,s3:296,s4:315,s5:334,s6:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[220]} run data modify entity @s data.gomoku.win append value 220
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:201,s1:182,s2:163,s3:144,s4:125,s5:106,s6:87,s7:68,s8:49,s9:30,s10:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:239,s1:258,s2:277,s3:296,s4:315,s5:334,s6:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:200,s1:180,s2:160,s3:140,s4:120,s5:100,s6:80,s7:60,s8:40,s9:20,s10:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:240,s1:260,s2:280,s3:300,s4:320,s5:340,s6:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[220]} run data modify entity @s data.gomoku.win append value 220
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:200,s1:180,s2:160,s3:140,s4:120,s5:100,s6:80,s7:60,s8:40,s9:20,s10:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:240,s1:260,s2:280,s3:300,s4:320,s5:340,s6:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:238,s1:256,s2:274,s3:292,s4:310,s5:328,s6:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:202,s1:184,s2:166,s3:148,s4:130,s5:112,s6:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[220]} run data modify entity @s data.gomoku.win append value 220
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:238,s1:256,s2:274,s3:292,s4:310,s5:328,s6:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:202,s1:184,s2:166,s3:148,s4:130,s5:112,s6:94}
