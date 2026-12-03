execute unless score #b24 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:23,s1:22,s2:21,s3:20,s4:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:25,s1:26,s2:27,s3:28,s4:29,s5:30,s6:31,s7:32,s8:33,s9:34,s10:35,s11:36,s12:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[24]} run data modify entity @s data.gomoku.win append value 24
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:23,s1:22,s2:21,s3:20,s4:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:25,s1:26,s2:27,s3:28,s4:29,s5:30,s6:31,s7:32,s8:33,s9:34,s10:35,s11:36,s12:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:43,s1:62,s2:81,s3:100,s4:119,s5:138,s6:157,s7:176,s8:195,s9:214,s10:233,s11:252,s12:271,s13:290,s14:309,s15:328,s16:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[24]} run data modify entity @s data.gomoku.win append value 24
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:43,s1:62,s2:81,s3:100,s4:119,s5:138,s6:157,s7:176,s8:195,s9:214,s10:233,s11:252,s12:271,s13:290,s14:309,s15:328,s16:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:44,s1:64,s2:84,s3:104,s4:124,s5:144,s6:164,s7:184,s8:204,s9:224,s10:244,s11:264,s12:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[24]} run data modify entity @s data.gomoku.win append value 24
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:44,s1:64,s2:84,s3:104,s4:124,s5:144,s6:164,s7:184,s8:204,s9:224,s10:244,s11:264,s12:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:42,s1:60,s2:78,s3:96,s4:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:6}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[24]} run data modify entity @s data.gomoku.win append value 24
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:42,s1:60,s2:78,s3:96,s4:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:6}
