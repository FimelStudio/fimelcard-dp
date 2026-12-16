execute unless score #b326 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:325,s1:324,s2:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:327,s1:328,s2:329,s3:330,s4:331,s5:332,s6:333,s7:334,s8:335,s9:336,s10:337,s11:338,s12:339,s13:340,s14:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[326]} run data modify entity @s data.gomoku.win append value 326
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:325,s1:324,s2:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:327,s1:328,s2:329,s3:330,s4:331,s5:332,s6:333,s7:334,s8:335,s9:336,s10:337,s11:338,s12:339,s13:340,s14:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:307,s1:288,s2:269,s3:250,s4:231,s5:212,s6:193,s7:174,s8:155,s9:136,s10:117,s11:98,s12:79,s13:60,s14:41,s15:22,s16:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[326]} run data modify entity @s data.gomoku.win append value 326
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:307,s1:288,s2:269,s3:250,s4:231,s5:212,s6:193,s7:174,s8:155,s9:136,s10:117,s11:98,s12:79,s13:60,s14:41,s15:22,s16:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:306,s1:286,s2:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[326]} run data modify entity @s data.gomoku.win append value 326
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:306,s1:286,s2:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:308,s1:290,s2:272,s3:254,s4:236,s5:218,s6:200,s7:182,s8:164,s9:146,s10:128,s11:110,s12:92,s13:74,s14:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[326]} run data modify entity @s data.gomoku.win append value 326
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:308,s1:290,s2:272,s3:254,s4:236,s5:218,s6:200,s7:182,s8:164,s9:146,s10:128,s11:110,s12:92,s13:74,s14:56}
