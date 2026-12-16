execute unless score #b12 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:11,s1:10,s2:9,s3:8,s4:7,s5:6,s6:5,s7:4,s8:3,s9:2,s10:1,s11:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:13,s1:14,s2:15,s3:16,s4:17,s5:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[12]} run data modify entity @s data.gomoku.win append value 12
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:11,s1:10,s2:9,s3:8,s4:7,s5:6,s6:5,s7:4,s8:3,s9:2,s10:1,s11:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:13,s1:14,s2:15,s3:16,s4:17,s5:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:31,s1:50,s2:69,s3:88,s4:107,s5:126,s6:145,s7:164,s8:183,s9:202,s10:221,s11:240,s12:259,s13:278,s14:297,s15:316,s16:335,s17:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[12]} run data modify entity @s data.gomoku.win append value 12
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:31,s1:50,s2:69,s3:88,s4:107,s5:126,s6:145,s7:164,s8:183,s9:202,s10:221,s11:240,s12:259,s13:278,s14:297,s15:316,s16:335,s17:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:32,s1:52,s2:72,s3:92,s4:112,s5:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[12]} run data modify entity @s data.gomoku.win append value 12
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:32,s1:52,s2:72,s3:92,s4:112,s5:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:30,s1:48,s2:66,s3:84,s4:102,s5:120,s6:138,s7:156,s8:174,s9:192,s10:210,s11:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[12]} run data modify entity @s data.gomoku.win append value 12
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:30,s1:48,s2:66,s3:84,s4:102,s5:120,s6:138,s7:156,s8:174,s9:192,s10:210,s11:228}
