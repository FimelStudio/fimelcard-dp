execute unless score #b348 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:347,s1:346,s2:345,s3:344,s4:343,s5:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:349,s1:350,s2:351,s3:352,s4:353,s5:354,s6:355,s7:356,s8:357,s9:358,s10:359,s11:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[348]} run data modify entity @s data.gomoku.win append value 348
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:347,s1:346,s2:345,s3:344,s4:343,s5:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:349,s1:350,s2:351,s3:352,s4:353,s5:354,s6:355,s7:356,s8:357,s9:358,s10:359,s11:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:329,s1:310,s2:291,s3:272,s4:253,s5:234,s6:215,s7:196,s8:177,s9:158,s10:139,s11:120,s12:101,s13:82,s14:63,s15:44,s16:25,s17:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[348]} run data modify entity @s data.gomoku.win append value 348
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:329,s1:310,s2:291,s3:272,s4:253,s5:234,s6:215,s7:196,s8:177,s9:158,s10:139,s11:120,s12:101,s13:82,s14:63,s15:44,s16:25,s17:6}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:328,s1:308,s2:288,s3:268,s4:248,s5:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[348]} run data modify entity @s data.gomoku.win append value 348
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:328,s1:308,s2:288,s3:268,s4:248,s5:228}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:330,s1:312,s2:294,s3:276,s4:258,s5:240,s6:222,s7:204,s8:186,s9:168,s10:150,s11:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[348]} run data modify entity @s data.gomoku.win append value 348
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:330,s1:312,s2:294,s3:276,s4:258,s5:240,s6:222,s7:204,s8:186,s9:168,s10:150,s11:132}
