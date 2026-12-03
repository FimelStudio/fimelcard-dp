execute unless score #b308 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:307,s1:306,s2:305,s3:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:309,s1:310,s2:311,s3:312,s4:313,s5:314,s6:315,s7:316,s8:317,s9:318,s10:319,s11:320,s12:321,s13:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[308]} run data modify entity @s data.gomoku.win append value 308
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:307,s1:306,s2:305,s3:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:309,s1:310,s2:311,s3:312,s4:313,s5:314,s6:315,s7:316,s8:317,s9:318,s10:319,s11:320,s12:321,s13:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:289,s1:270,s2:251,s3:232,s4:213,s5:194,s6:175,s7:156,s8:137,s9:118,s10:99,s11:80,s12:61,s13:42,s14:23,s15:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:327,s1:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[308]} run data modify entity @s data.gomoku.win append value 308
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:289,s1:270,s2:251,s3:232,s4:213,s5:194,s6:175,s7:156,s8:137,s9:118,s10:99,s11:80,s12:61,s13:42,s14:23,s15:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:327,s1:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:288,s1:268,s2:248,s3:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:328,s1:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[308]} run data modify entity @s data.gomoku.win append value 308
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:288,s1:268,s2:248,s3:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:328,s1:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:326,s1:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:290,s1:272,s2:254,s3:236,s4:218,s5:200,s6:182,s7:164,s8:146,s9:128,s10:110,s11:92,s12:74,s13:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[308]} run data modify entity @s data.gomoku.win append value 308
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:326,s1:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:290,s1:272,s2:254,s3:236,s4:218,s5:200,s6:182,s7:164,s8:146,s9:128,s10:110,s11:92,s12:74,s13:56}
