execute unless score #b165 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:164,s1:163,s2:162,s3:161,s4:160,s5:159,s6:158,s7:157,s8:156,s9:155,s10:154,s11:153,s12:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:166,s1:167,s2:168,s3:169,s4:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[165]} run data modify entity @s data.gomoku.win append value 165
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:164,s1:163,s2:162,s3:161,s4:160,s5:159,s6:158,s7:157,s8:156,s9:155,s10:154,s11:153,s12:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:166,s1:167,s2:168,s3:169,s4:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:146,s1:127,s2:108,s3:89,s4:70,s5:51,s6:32,s7:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:184,s1:203,s2:222,s3:241,s4:260,s5:279,s6:298,s7:317,s8:336,s9:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[165]} run data modify entity @s data.gomoku.win append value 165
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:146,s1:127,s2:108,s3:89,s4:70,s5:51,s6:32,s7:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:184,s1:203,s2:222,s3:241,s4:260,s5:279,s6:298,s7:317,s8:336,s9:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:145,s1:125,s2:105,s3:85,s4:65,s5:45,s6:25,s7:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:185,s1:205,s2:225,s3:245,s4:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[165]} run data modify entity @s data.gomoku.win append value 165
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:145,s1:125,s2:105,s3:85,s4:65,s5:45,s6:25,s7:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:185,s1:205,s2:225,s3:245,s4:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:183,s1:201,s2:219,s3:237,s4:255,s5:273,s6:291,s7:309,s8:327,s9:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:147,s1:129,s2:111,s3:93,s4:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[165]} run data modify entity @s data.gomoku.win append value 165
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:183,s1:201,s2:219,s3:237,s4:255,s5:273,s6:291,s7:309,s8:327,s9:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:147,s1:129,s2:111,s3:93,s4:75}
