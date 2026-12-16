execute unless score #b48 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:47,s1:46,s2:45,s3:44,s4:43,s5:42,s6:41,s7:40,s8:39,s9:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:49,s1:50,s2:51,s3:52,s4:53,s5:54,s6:55,s7:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[48]} run data modify entity @s data.gomoku.win append value 48
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:47,s1:46,s2:45,s3:44,s4:43,s5:42,s6:41,s7:40,s8:39,s9:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:49,s1:50,s2:51,s3:52,s4:53,s5:54,s6:55,s7:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:29,s1:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:67,s1:86,s2:105,s3:124,s4:143,s5:162,s6:181,s7:200,s8:219,s9:238,s10:257,s11:276,s12:295,s13:314,s14:333,s15:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[48]} run data modify entity @s data.gomoku.win append value 48
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:29,s1:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:67,s1:86,s2:105,s3:124,s4:143,s5:162,s6:181,s7:200,s8:219,s9:238,s10:257,s11:276,s12:295,s13:314,s14:333,s15:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:28,s1:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:68,s1:88,s2:108,s3:128,s4:148,s5:168,s6:188,s7:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[48]} run data modify entity @s data.gomoku.win append value 48
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:28,s1:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:68,s1:88,s2:108,s3:128,s4:148,s5:168,s6:188,s7:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:66,s1:84,s2:102,s3:120,s4:138,s5:156,s6:174,s7:192,s8:210,s9:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:30,s1:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[48]} run data modify entity @s data.gomoku.win append value 48
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:66,s1:84,s2:102,s3:120,s4:138,s5:156,s6:174,s7:192,s8:210,s9:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:30,s1:12}
