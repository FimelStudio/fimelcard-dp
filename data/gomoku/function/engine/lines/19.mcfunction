execute unless score #b19 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:20,s1:21,s2:22,s3:23,s4:24,s5:25,s6:26,s7:27,s8:28,s9:29,s10:30,s11:31,s12:32,s13:33,s14:34,s15:35,s16:36,s17:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[19]} run data modify entity @s data.gomoku.win append value 19
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:20,s1:21,s2:22,s3:23,s4:24,s5:25,s6:26,s7:27,s8:28,s9:29,s10:30,s11:31,s12:32,s13:33,s14:34,s15:35,s16:36,s17:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:38,s1:57,s2:76,s3:95,s4:114,s5:133,s6:152,s7:171,s8:190,s9:209,s10:228,s11:247,s12:266,s13:285,s14:304,s15:323,s16:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[19]} run data modify entity @s data.gomoku.win append value 19
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:38,s1:57,s2:76,s3:95,s4:114,s5:133,s6:152,s7:171,s8:190,s9:209,s10:228,s11:247,s12:266,s13:285,s14:304,s15:323,s16:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:39,s1:59,s2:79,s3:99,s4:119,s5:139,s6:159,s7:179,s8:199,s9:219,s10:239,s11:259,s12:279,s13:299,s14:319,s15:339,s16:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[19]} run data modify entity @s data.gomoku.win append value 19
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:39,s1:59,s2:79,s3:99,s4:119,s5:139,s6:159,s7:179,s8:199,s9:219,s10:239,s11:259,s12:279,s13:299,s14:319,s15:339,s16:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:1}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[19]} run data modify entity @s data.gomoku.win append value 19
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:1}
