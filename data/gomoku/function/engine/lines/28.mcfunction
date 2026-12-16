execute unless score #b28 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:27,s1:26,s2:25,s3:24,s4:23,s5:22,s6:21,s7:20,s8:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:29,s1:30,s2:31,s3:32,s4:33,s5:34,s6:35,s7:36,s8:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[28]} run data modify entity @s data.gomoku.win append value 28
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:27,s1:26,s2:25,s3:24,s4:23,s5:22,s6:21,s7:20,s8:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:29,s1:30,s2:31,s3:32,s4:33,s5:34,s6:35,s7:36,s8:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:47,s1:66,s2:85,s3:104,s4:123,s5:142,s6:161,s7:180,s8:199,s9:218,s10:237,s11:256,s12:275,s13:294,s14:313,s15:332,s16:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[28]} run data modify entity @s data.gomoku.win append value 28
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:47,s1:66,s2:85,s3:104,s4:123,s5:142,s6:161,s7:180,s8:199,s9:218,s10:237,s11:256,s12:275,s13:294,s14:313,s15:332,s16:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:48,s1:68,s2:88,s3:108,s4:128,s5:148,s6:168,s7:188,s8:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[28]} run data modify entity @s data.gomoku.win append value 28
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:48,s1:68,s2:88,s3:108,s4:128,s5:148,s6:168,s7:188,s8:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:46,s1:64,s2:82,s3:100,s4:118,s5:136,s6:154,s7:172,s8:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[28]} run data modify entity @s data.gomoku.win append value 28
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:46,s1:64,s2:82,s3:100,s4:118,s5:136,s6:154,s7:172,s8:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:10}
