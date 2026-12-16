execute unless score #b31 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:30,s1:29,s2:28,s3:27,s4:26,s5:25,s6:24,s7:23,s8:22,s9:21,s10:20,s11:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:32,s1:33,s2:34,s3:35,s4:36,s5:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[31]} run data modify entity @s data.gomoku.win append value 31
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:30,s1:29,s2:28,s3:27,s4:26,s5:25,s6:24,s7:23,s8:22,s9:21,s10:20,s11:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:32,s1:33,s2:34,s3:35,s4:36,s5:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:50,s1:69,s2:88,s3:107,s4:126,s5:145,s6:164,s7:183,s8:202,s9:221,s10:240,s11:259,s12:278,s13:297,s14:316,s15:335,s16:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[31]} run data modify entity @s data.gomoku.win append value 31
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:50,s1:69,s2:88,s3:107,s4:126,s5:145,s6:164,s7:183,s8:202,s9:221,s10:240,s11:259,s12:278,s13:297,s14:316,s15:335,s16:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:51,s1:71,s2:91,s3:111,s4:131,s5:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[31]} run data modify entity @s data.gomoku.win append value 31
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:51,s1:71,s2:91,s3:111,s4:131,s5:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:49,s1:67,s2:85,s3:103,s4:121,s5:139,s6:157,s7:175,s8:193,s9:211,s10:229,s11:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[31]} run data modify entity @s data.gomoku.win append value 31
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:49,s1:67,s2:85,s3:103,s4:121,s5:139,s6:157,s7:175,s8:193,s9:211,s10:229,s11:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:13}
