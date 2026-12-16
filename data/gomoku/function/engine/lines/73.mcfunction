execute unless score #b73 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:72,s1:71,s2:70,s3:69,s4:68,s5:67,s6:66,s7:65,s8:64,s9:63,s10:62,s11:61,s12:60,s13:59,s14:58,s15:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:74,s1:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[73]} run data modify entity @s data.gomoku.win append value 73
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:72,s1:71,s2:70,s3:69,s4:68,s5:67,s6:66,s7:65,s8:64,s9:63,s10:62,s11:61,s12:60,s13:59,s14:58,s15:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:74,s1:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:54,s1:35,s2:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:92,s1:111,s2:130,s3:149,s4:168,s5:187,s6:206,s7:225,s8:244,s9:263,s10:282,s11:301,s12:320,s13:339,s14:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[73]} run data modify entity @s data.gomoku.win append value 73
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:54,s1:35,s2:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:92,s1:111,s2:130,s3:149,s4:168,s5:187,s6:206,s7:225,s8:244,s9:263,s10:282,s11:301,s12:320,s13:339,s14:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:53,s1:33,s2:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:93,s1:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[73]} run data modify entity @s data.gomoku.win append value 73
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:53,s1:33,s2:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:93,s1:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:91,s1:109,s2:127,s3:145,s4:163,s5:181,s6:199,s7:217,s8:235,s9:253,s10:271,s11:289,s12:307,s13:325,s14:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:55,s1:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[73]} run data modify entity @s data.gomoku.win append value 73
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:91,s1:109,s2:127,s3:145,s4:163,s5:181,s6:199,s7:217,s8:235,s9:253,s10:271,s11:289,s12:307,s13:325,s14:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:55,s1:37}
