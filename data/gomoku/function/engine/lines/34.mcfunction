execute unless score #b34 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:33,s1:32,s2:31,s3:30,s4:29,s5:28,s6:27,s7:26,s8:25,s9:24,s10:23,s11:22,s12:21,s13:20,s14:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:35,s1:36,s2:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[34]} run data modify entity @s data.gomoku.win append value 34
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:33,s1:32,s2:31,s3:30,s4:29,s5:28,s6:27,s7:26,s8:25,s9:24,s10:23,s11:22,s12:21,s13:20,s14:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:35,s1:36,s2:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:53,s1:72,s2:91,s3:110,s4:129,s5:148,s6:167,s7:186,s8:205,s9:224,s10:243,s11:262,s12:281,s13:300,s14:319,s15:338,s16:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[34]} run data modify entity @s data.gomoku.win append value 34
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:53,s1:72,s2:91,s3:110,s4:129,s5:148,s6:167,s7:186,s8:205,s9:224,s10:243,s11:262,s12:281,s13:300,s14:319,s15:338,s16:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:54,s1:74,s2:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[34]} run data modify entity @s data.gomoku.win append value 34
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:54,s1:74,s2:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:52,s1:70,s2:88,s3:106,s4:124,s5:142,s6:160,s7:178,s8:196,s9:214,s10:232,s11:250,s12:268,s13:286,s14:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[34]} run data modify entity @s data.gomoku.win append value 34
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:52,s1:70,s2:88,s3:106,s4:124,s5:142,s6:160,s7:178,s8:196,s9:214,s10:232,s11:250,s12:268,s13:286,s14:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:16}
