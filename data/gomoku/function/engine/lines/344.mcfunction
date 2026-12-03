execute unless score #b344 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:343,s1:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:345,s1:346,s2:347,s3:348,s4:349,s5:350,s6:351,s7:352,s8:353,s9:354,s10:355,s11:356,s12:357,s13:358,s14:359,s15:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[344]} run data modify entity @s data.gomoku.win append value 344
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:343,s1:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:345,s1:346,s2:347,s3:348,s4:349,s5:350,s6:351,s7:352,s8:353,s9:354,s10:355,s11:356,s12:357,s13:358,s14:359,s15:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:325,s1:306,s2:287,s3:268,s4:249,s5:230,s6:211,s7:192,s8:173,s9:154,s10:135,s11:116,s12:97,s13:78,s14:59,s15:40,s16:21,s17:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[344]} run data modify entity @s data.gomoku.win append value 344
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:325,s1:306,s2:287,s3:268,s4:249,s5:230,s6:211,s7:192,s8:173,s9:154,s10:135,s11:116,s12:97,s13:78,s14:59,s15:40,s16:21,s17:2}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:324,s1:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[344]} run data modify entity @s data.gomoku.win append value 344
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:324,s1:304}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:326,s1:308,s2:290,s3:272,s4:254,s5:236,s6:218,s7:200,s8:182,s9:164,s10:146,s11:128,s12:110,s13:92,s14:74,s15:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[344]} run data modify entity @s data.gomoku.win append value 344
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:326,s1:308,s2:290,s3:272,s4:254,s5:236,s6:218,s7:200,s8:182,s9:164,s10:146,s11:128,s12:110,s13:92,s14:74,s15:56}
