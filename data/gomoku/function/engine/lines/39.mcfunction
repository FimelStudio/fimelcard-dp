execute unless score #b39 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:40,s1:41,s2:42,s3:43,s4:44,s5:45,s6:46,s7:47,s8:48,s9:49,s10:50,s11:51,s12:52,s13:53,s14:54,s15:55,s16:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[39]} run data modify entity @s data.gomoku.win append value 39
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:40,s1:41,s2:42,s3:43,s4:44,s5:45,s6:46,s7:47,s8:48,s9:49,s10:50,s11:51,s12:52,s13:53,s14:54,s15:55,s16:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:20,s1:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:58,s1:77,s2:96,s3:115,s4:134,s5:153,s6:172,s7:191,s8:210,s9:229,s10:248,s11:267,s12:286,s13:305,s14:324,s15:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[39]} run data modify entity @s data.gomoku.win append value 39
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:20,s1:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:58,s1:77,s2:96,s3:115,s4:134,s5:153,s6:172,s7:191,s8:210,s9:229,s10:248,s11:267,s12:286,s13:305,s14:324,s15:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:59,s1:79,s2:99,s3:119,s4:139,s5:159,s6:179,s7:199,s8:219,s9:239,s10:259,s11:279,s12:299,s13:319,s14:339,s15:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[39]} run data modify entity @s data.gomoku.win append value 39
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:59,s1:79,s2:99,s3:119,s4:139,s5:159,s6:179,s7:199,s8:219,s9:239,s10:259,s11:279,s12:299,s13:319,s14:339,s15:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:21,s1:3}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[39]} run data modify entity @s data.gomoku.win append value 39
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:21,s1:3}
