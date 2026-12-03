execute unless score #b309 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:308,s1:307,s2:306,s3:305,s4:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:310,s1:311,s2:312,s3:313,s4:314,s5:315,s6:316,s7:317,s8:318,s9:319,s10:320,s11:321,s12:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[309]} run data modify entity @s data.gomoku.win append value 309
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:308,s1:307,s2:306,s3:305,s4:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:310,s1:311,s2:312,s3:313,s4:314,s5:315,s6:316,s7:317,s8:318,s9:319,s10:320,s11:321,s12:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:290,s1:271,s2:252,s3:233,s4:214,s5:195,s6:176,s7:157,s8:138,s9:119,s10:100,s11:81,s12:62,s13:43,s14:24,s15:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:328,s1:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[309]} run data modify entity @s data.gomoku.win append value 309
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:290,s1:271,s2:252,s3:233,s4:214,s5:195,s6:176,s7:157,s8:138,s9:119,s10:100,s11:81,s12:62,s13:43,s14:24,s15:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:328,s1:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:289,s1:269,s2:249,s3:229,s4:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:329,s1:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[309]} run data modify entity @s data.gomoku.win append value 309
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:289,s1:269,s2:249,s3:229,s4:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:329,s1:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:327,s1:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:291,s1:273,s2:255,s3:237,s4:219,s5:201,s6:183,s7:165,s8:147,s9:129,s10:111,s11:93,s12:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[309]} run data modify entity @s data.gomoku.win append value 309
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:327,s1:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:291,s1:273,s2:255,s3:237,s4:219,s5:201,s6:183,s7:165,s8:147,s9:129,s10:111,s11:93,s12:75}
