execute unless score #b55 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:54,s1:53,s2:52,s3:51,s4:50,s5:49,s6:48,s7:47,s8:46,s9:45,s10:44,s11:43,s12:42,s13:41,s14:40,s15:39,s16:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[55]} run data modify entity @s data.gomoku.win append value 55
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:54,s1:53,s2:52,s3:51,s4:50,s5:49,s6:48,s7:47,s8:46,s9:45,s10:44,s11:43,s12:42,s13:41,s14:40,s15:39,s16:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:36,s1:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:74,s1:93,s2:112,s3:131,s4:150,s5:169,s6:188,s7:207,s8:226,s9:245,s10:264,s11:283,s12:302,s13:321,s14:340,s15:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[55]} run data modify entity @s data.gomoku.win append value 55
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:36,s1:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:74,s1:93,s2:112,s3:131,s4:150,s5:169,s6:188,s7:207,s8:226,s9:245,s10:264,s11:283,s12:302,s13:321,s14:340,s15:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:35,s1:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[55]} run data modify entity @s data.gomoku.win append value 55
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:35,s1:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:73,s1:91,s2:109,s3:127,s4:145,s5:163,s6:181,s7:199,s8:217,s9:235,s10:253,s11:271,s12:289,s13:307,s14:325,s15:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[55]} run data modify entity @s data.gomoku.win append value 55
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:73,s1:91,s2:109,s3:127,s4:145,s5:163,s6:181,s7:199,s8:217,s9:235,s10:253,s11:271,s12:289,s13:307,s14:325,s15:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:37}
