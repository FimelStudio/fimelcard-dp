execute unless score #b75 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:74,s1:73,s2:72,s3:71,s4:70,s5:69,s6:68,s7:67,s8:66,s9:65,s10:64,s11:63,s12:62,s13:61,s14:60,s15:59,s16:58,s17:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[75]} run data modify entity @s data.gomoku.win append value 75
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:74,s1:73,s2:72,s3:71,s4:70,s5:69,s6:68,s7:67,s8:66,s9:65,s10:64,s11:63,s12:62,s13:61,s14:60,s15:59,s16:58,s17:57}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:56,s1:37,s2:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:94,s1:113,s2:132,s3:151,s4:170,s5:189,s6:208,s7:227,s8:246,s9:265,s10:284,s11:303,s12:322,s13:341,s14:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[75]} run data modify entity @s data.gomoku.win append value 75
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:56,s1:37,s2:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:94,s1:113,s2:132,s3:151,s4:170,s5:189,s6:208,s7:227,s8:246,s9:265,s10:284,s11:303,s12:322,s13:341,s14:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:55,s1:35,s2:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[75]} run data modify entity @s data.gomoku.win append value 75
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:55,s1:35,s2:15}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:93,s1:111,s2:129,s3:147,s4:165,s5:183,s6:201,s7:219,s8:237,s9:255,s10:273,s11:291,s12:309,s13:327,s14:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[75]} run data modify entity @s data.gomoku.win append value 75
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:93,s1:111,s2:129,s3:147,s4:165,s5:183,s6:201,s7:219,s8:237,s9:255,s10:273,s11:291,s12:309,s13:327,s14:345}
