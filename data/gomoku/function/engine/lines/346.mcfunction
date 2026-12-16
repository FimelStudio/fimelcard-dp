execute unless score #b346 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:345,s1:344,s2:343,s3:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:347,s1:348,s2:349,s3:350,s4:351,s5:352,s6:353,s7:354,s8:355,s9:356,s10:357,s11:358,s12:359,s13:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[346]} run data modify entity @s data.gomoku.win append value 346
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:345,s1:344,s2:343,s3:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:347,s1:348,s2:349,s3:350,s4:351,s5:352,s6:353,s7:354,s8:355,s9:356,s10:357,s11:358,s12:359,s13:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:327,s1:308,s2:289,s3:270,s4:251,s5:232,s6:213,s7:194,s8:175,s9:156,s10:137,s11:118,s12:99,s13:80,s14:61,s15:42,s16:23,s17:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[346]} run data modify entity @s data.gomoku.win append value 346
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:327,s1:308,s2:289,s3:270,s4:251,s5:232,s6:213,s7:194,s8:175,s9:156,s10:137,s11:118,s12:99,s13:80,s14:61,s15:42,s16:23,s17:4}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:326,s1:306,s2:286,s3:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[346]} run data modify entity @s data.gomoku.win append value 346
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:326,s1:306,s2:286,s3:266}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:328,s1:310,s2:292,s3:274,s4:256,s5:238,s6:220,s7:202,s8:184,s9:166,s10:148,s11:130,s12:112,s13:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[346]} run data modify entity @s data.gomoku.win append value 346
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:328,s1:310,s2:292,s3:274,s4:256,s5:238,s6:220,s7:202,s8:184,s9:166,s10:148,s11:130,s12:112,s13:94}
