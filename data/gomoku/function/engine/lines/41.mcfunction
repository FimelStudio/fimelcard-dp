execute unless score #b41 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:40,s1:39,s2:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:42,s1:43,s2:44,s3:45,s4:46,s5:47,s6:48,s7:49,s8:50,s9:51,s10:52,s11:53,s12:54,s13:55,s14:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[41]} run data modify entity @s data.gomoku.win append value 41
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:40,s1:39,s2:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:42,s1:43,s2:44,s3:45,s4:46,s5:47,s6:48,s7:49,s8:50,s9:51,s10:52,s11:53,s12:54,s13:55,s14:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:22,s1:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:60,s1:79,s2:98,s3:117,s4:136,s5:155,s6:174,s7:193,s8:212,s9:231,s10:250,s11:269,s12:288,s13:307,s14:326,s15:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[41]} run data modify entity @s data.gomoku.win append value 41
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:22,s1:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:60,s1:79,s2:98,s3:117,s4:136,s5:155,s6:174,s7:193,s8:212,s9:231,s10:250,s11:269,s12:288,s13:307,s14:326,s15:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:21,s1:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:61,s1:81,s2:101,s3:121,s4:141,s5:161,s6:181,s7:201,s8:221,s9:241,s10:261,s11:281,s12:301,s13:321,s14:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[41]} run data modify entity @s data.gomoku.win append value 41
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:21,s1:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:61,s1:81,s2:101,s3:121,s4:141,s5:161,s6:181,s7:201,s8:221,s9:241,s10:261,s11:281,s12:301,s13:321,s14:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:59,s1:77,s2:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:23,s1:5}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[41]} run data modify entity @s data.gomoku.win append value 41
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:59,s1:77,s2:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:23,s1:5}
