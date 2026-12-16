execute unless score #b23 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:22,s1:21,s2:20,s3:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:24,s1:25,s2:26,s3:27,s4:28,s5:29,s6:30,s7:31,s8:32,s9:33,s10:34,s11:35,s12:36,s13:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[23]} run data modify entity @s data.gomoku.win append value 23
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:22,s1:21,s2:20,s3:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:24,s1:25,s2:26,s3:27,s4:28,s5:29,s6:30,s7:31,s8:32,s9:33,s10:34,s11:35,s12:36,s13:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:42,s1:61,s2:80,s3:99,s4:118,s5:137,s6:156,s7:175,s8:194,s9:213,s10:232,s11:251,s12:270,s13:289,s14:308,s15:327,s16:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[23]} run data modify entity @s data.gomoku.win append value 23
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:42,s1:61,s2:80,s3:99,s4:118,s5:137,s6:156,s7:175,s8:194,s9:213,s10:232,s11:251,s12:270,s13:289,s14:308,s15:327,s16:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:43,s1:63,s2:83,s3:103,s4:123,s5:143,s6:163,s7:183,s8:203,s9:223,s10:243,s11:263,s12:283,s13:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[23]} run data modify entity @s data.gomoku.win append value 23
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:43,s1:63,s2:83,s3:103,s4:123,s5:143,s6:163,s7:183,s8:203,s9:223,s10:243,s11:263,s12:283,s13:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:41,s1:59,s2:77,s3:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:5}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[23]} run data modify entity @s data.gomoku.win append value 23
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:41,s1:59,s2:77,s3:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:5}
