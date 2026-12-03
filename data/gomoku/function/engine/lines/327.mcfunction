execute unless score #b327 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:326,s1:325,s2:324,s3:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:328,s1:329,s2:330,s3:331,s4:332,s5:333,s6:334,s7:335,s8:336,s9:337,s10:338,s11:339,s12:340,s13:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[327]} run data modify entity @s data.gomoku.win append value 327
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:326,s1:325,s2:324,s3:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:328,s1:329,s2:330,s3:331,s4:332,s5:333,s6:334,s7:335,s8:336,s9:337,s10:338,s11:339,s12:340,s13:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:308,s1:289,s2:270,s3:251,s4:232,s5:213,s6:194,s7:175,s8:156,s9:137,s10:118,s11:99,s12:80,s13:61,s14:42,s15:23,s16:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[327]} run data modify entity @s data.gomoku.win append value 327
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:308,s1:289,s2:270,s3:251,s4:232,s5:213,s6:194,s7:175,s8:156,s9:137,s10:118,s11:99,s12:80,s13:61,s14:42,s15:23,s16:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:307,s1:287,s2:267,s3:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[327]} run data modify entity @s data.gomoku.win append value 327
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:307,s1:287,s2:267,s3:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:309,s1:291,s2:273,s3:255,s4:237,s5:219,s6:201,s7:183,s8:165,s9:147,s10:129,s11:111,s12:93,s13:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[327]} run data modify entity @s data.gomoku.win append value 327
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:309,s1:291,s2:273,s3:255,s4:237,s5:219,s6:201,s7:183,s8:165,s9:147,s10:129,s11:111,s12:93,s13:75}
