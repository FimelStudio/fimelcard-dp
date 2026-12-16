execute unless score #b182 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:181,s1:180,s2:179,s3:178,s4:177,s5:176,s6:175,s7:174,s8:173,s9:172,s10:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:183,s1:184,s2:185,s3:186,s4:187,s5:188,s6:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[182]} run data modify entity @s data.gomoku.win append value 182
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:181,s1:180,s2:179,s3:178,s4:177,s5:176,s6:175,s7:174,s8:173,s9:172,s10:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:183,s1:184,s2:185,s3:186,s4:187,s5:188,s6:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:163,s1:144,s2:125,s3:106,s4:87,s5:68,s6:49,s7:30,s8:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:201,s1:220,s2:239,s3:258,s4:277,s5:296,s6:315,s7:334,s8:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[182]} run data modify entity @s data.gomoku.win append value 182
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:163,s1:144,s2:125,s3:106,s4:87,s5:68,s6:49,s7:30,s8:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:201,s1:220,s2:239,s3:258,s4:277,s5:296,s6:315,s7:334,s8:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:162,s1:142,s2:122,s3:102,s4:82,s5:62,s6:42,s7:22,s8:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:202,s1:222,s2:242,s3:262,s4:282,s5:302,s6:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[182]} run data modify entity @s data.gomoku.win append value 182
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:162,s1:142,s2:122,s3:102,s4:82,s5:62,s6:42,s7:22,s8:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:202,s1:222,s2:242,s3:262,s4:282,s5:302,s6:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:200,s1:218,s2:236,s3:254,s4:272,s5:290,s6:308,s7:326,s8:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:164,s1:146,s2:128,s3:110,s4:92,s5:74,s6:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[182]} run data modify entity @s data.gomoku.win append value 182
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:200,s1:218,s2:236,s3:254,s4:272,s5:290,s6:308,s7:326,s8:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:164,s1:146,s2:128,s3:110,s4:92,s5:74,s6:56}
