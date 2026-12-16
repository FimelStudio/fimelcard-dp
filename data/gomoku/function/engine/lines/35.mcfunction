execute unless score #b35 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:34,s1:33,s2:32,s3:31,s4:30,s5:29,s6:28,s7:27,s8:26,s9:25,s10:24,s11:23,s12:22,s13:21,s14:20,s15:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:36,s1:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[35]} run data modify entity @s data.gomoku.win append value 35
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:34,s1:33,s2:32,s3:31,s4:30,s5:29,s6:28,s7:27,s8:26,s9:25,s10:24,s11:23,s12:22,s13:21,s14:20,s15:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:36,s1:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:54,s1:73,s2:92,s3:111,s4:130,s5:149,s6:168,s7:187,s8:206,s9:225,s10:244,s11:263,s12:282,s13:301,s14:320,s15:339,s16:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[35]} run data modify entity @s data.gomoku.win append value 35
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:54,s1:73,s2:92,s3:111,s4:130,s5:149,s6:168,s7:187,s8:206,s9:225,s10:244,s11:263,s12:282,s13:301,s14:320,s15:339,s16:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:55,s1:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[35]} run data modify entity @s data.gomoku.win append value 35
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:55,s1:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:53,s1:71,s2:89,s3:107,s4:125,s5:143,s6:161,s7:179,s8:197,s9:215,s10:233,s11:251,s12:269,s13:287,s14:305,s15:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[35]} run data modify entity @s data.gomoku.win append value 35
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:53,s1:71,s2:89,s3:107,s4:125,s5:143,s6:161,s7:179,s8:197,s9:215,s10:233,s11:251,s12:269,s13:287,s14:305,s15:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:17}
