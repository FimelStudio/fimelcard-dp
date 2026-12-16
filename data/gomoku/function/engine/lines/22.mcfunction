execute unless score #b22 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:21,s1:20,s2:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:23,s1:24,s2:25,s3:26,s4:27,s5:28,s6:29,s7:30,s8:31,s9:32,s10:33,s11:34,s12:35,s13:36,s14:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[22]} run data modify entity @s data.gomoku.win append value 22
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:21,s1:20,s2:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:23,s1:24,s2:25,s3:26,s4:27,s5:28,s6:29,s7:30,s8:31,s9:32,s10:33,s11:34,s12:35,s13:36,s14:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:41,s1:60,s2:79,s3:98,s4:117,s5:136,s6:155,s7:174,s8:193,s9:212,s10:231,s11:250,s12:269,s13:288,s14:307,s15:326,s16:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[22]} run data modify entity @s data.gomoku.win append value 22
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:41,s1:60,s2:79,s3:98,s4:117,s5:136,s6:155,s7:174,s8:193,s9:212,s10:231,s11:250,s12:269,s13:288,s14:307,s15:326,s16:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:42,s1:62,s2:82,s3:102,s4:122,s5:142,s6:162,s7:182,s8:202,s9:222,s10:242,s11:262,s12:282,s13:302,s14:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[22]} run data modify entity @s data.gomoku.win append value 22
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:42,s1:62,s2:82,s3:102,s4:122,s5:142,s6:162,s7:182,s8:202,s9:222,s10:242,s11:262,s12:282,s13:302,s14:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:40,s1:58,s2:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:4}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[22]} run data modify entity @s data.gomoku.win append value 22
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:40,s1:58,s2:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:4}
