execute unless score #b29 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:28,s1:27,s2:26,s3:25,s4:24,s5:23,s6:22,s7:21,s8:20,s9:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:30,s1:31,s2:32,s3:33,s4:34,s5:35,s6:36,s7:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[29]} run data modify entity @s data.gomoku.win append value 29
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:28,s1:27,s2:26,s3:25,s4:24,s5:23,s6:22,s7:21,s8:20,s9:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:30,s1:31,s2:32,s3:33,s4:34,s5:35,s6:36,s7:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:48,s1:67,s2:86,s3:105,s4:124,s5:143,s6:162,s7:181,s8:200,s9:219,s10:238,s11:257,s12:276,s13:295,s14:314,s15:333,s16:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[29]} run data modify entity @s data.gomoku.win append value 29
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:48,s1:67,s2:86,s3:105,s4:124,s5:143,s6:162,s7:181,s8:200,s9:219,s10:238,s11:257,s12:276,s13:295,s14:314,s15:333,s16:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:49,s1:69,s2:89,s3:109,s4:129,s5:149,s6:169,s7:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[29]} run data modify entity @s data.gomoku.win append value 29
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:49,s1:69,s2:89,s3:109,s4:129,s5:149,s6:169,s7:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:47,s1:65,s2:83,s3:101,s4:119,s5:137,s6:155,s7:173,s8:191,s9:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[29]} run data modify entity @s data.gomoku.win append value 29
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:47,s1:65,s2:83,s3:101,s4:119,s5:137,s6:155,s7:173,s8:191,s9:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:11}
