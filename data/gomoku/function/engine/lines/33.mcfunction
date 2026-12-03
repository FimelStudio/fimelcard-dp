execute unless score #b33 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:32,s1:31,s2:30,s3:29,s4:28,s5:27,s6:26,s7:25,s8:24,s9:23,s10:22,s11:21,s12:20,s13:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:34,s1:35,s2:36,s3:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[33]} run data modify entity @s data.gomoku.win append value 33
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:32,s1:31,s2:30,s3:29,s4:28,s5:27,s6:26,s7:25,s8:24,s9:23,s10:22,s11:21,s12:20,s13:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:34,s1:35,s2:36,s3:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:52,s1:71,s2:90,s3:109,s4:128,s5:147,s6:166,s7:185,s8:204,s9:223,s10:242,s11:261,s12:280,s13:299,s14:318,s15:337,s16:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[33]} run data modify entity @s data.gomoku.win append value 33
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:52,s1:71,s2:90,s3:109,s4:128,s5:147,s6:166,s7:185,s8:204,s9:223,s10:242,s11:261,s12:280,s13:299,s14:318,s15:337,s16:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:53,s1:73,s2:93,s3:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[33]} run data modify entity @s data.gomoku.win append value 33
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:53,s1:73,s2:93,s3:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:51,s1:69,s2:87,s3:105,s4:123,s5:141,s6:159,s7:177,s8:195,s9:213,s10:231,s11:249,s12:267,s13:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[33]} run data modify entity @s data.gomoku.win append value 33
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:51,s1:69,s2:87,s3:105,s4:123,s5:141,s6:159,s7:177,s8:195,s9:213,s10:231,s11:249,s12:267,s13:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:15}
