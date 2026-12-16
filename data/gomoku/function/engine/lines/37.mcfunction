execute unless score #b37 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:36,s1:35,s2:34,s3:33,s4:32,s5:31,s6:30,s7:29,s8:28,s9:27,s10:26,s11:25,s12:24,s13:23,s14:22,s15:21,s16:20,s17:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[37]} run data modify entity @s data.gomoku.win append value 37
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:36,s1:35,s2:34,s3:33,s4:32,s5:31,s6:30,s7:29,s8:28,s9:27,s10:26,s11:25,s12:24,s13:23,s14:22,s15:21,s16:20,s17:19}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:56,s1:75,s2:94,s3:113,s4:132,s5:151,s6:170,s7:189,s8:208,s9:227,s10:246,s11:265,s12:284,s13:303,s14:322,s15:341,s16:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[37]} run data modify entity @s data.gomoku.win append value 37
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:56,s1:75,s2:94,s3:113,s4:132,s5:151,s6:170,s7:189,s8:208,s9:227,s10:246,s11:265,s12:284,s13:303,s14:322,s15:341,s16:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[37]} run data modify entity @s data.gomoku.win append value 37
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:17}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:55,s1:73,s2:91,s3:109,s4:127,s5:145,s6:163,s7:181,s8:199,s9:217,s10:235,s11:253,s12:271,s13:289,s14:307,s15:325,s16:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[37]} run data modify entity @s data.gomoku.win append value 37
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:55,s1:73,s2:91,s3:109,s4:127,s5:145,s6:163,s7:181,s8:199,s9:217,s10:235,s11:253,s12:271,s13:289,s14:307,s15:325,s16:343}
