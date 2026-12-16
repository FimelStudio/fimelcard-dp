execute unless score #b65 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:64,s1:63,s2:62,s3:61,s4:60,s5:59,s6:58,s7:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:66,s1:67,s2:68,s3:69,s4:70,s5:71,s6:72,s7:73,s8:74,s9:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[65]} run data modify entity @s data.gomoku.win append value 65
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:64,s1:63,s2:62,s3:61,s4:60,s5:59,s6:58,s7:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:66,s1:67,s2:68,s3:69,s4:70,s5:71,s6:72,s7:73,s8:74,s9:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:46,s1:27,s2:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:84,s1:103,s2:122,s3:141,s4:160,s5:179,s6:198,s7:217,s8:236,s9:255,s10:274,s11:293,s12:312,s13:331,s14:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[65]} run data modify entity @s data.gomoku.win append value 65
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:46,s1:27,s2:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:84,s1:103,s2:122,s3:141,s4:160,s5:179,s6:198,s7:217,s8:236,s9:255,s10:274,s11:293,s12:312,s13:331,s14:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:45,s1:25,s2:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:85,s1:105,s2:125,s3:145,s4:165,s5:185,s6:205,s7:225,s8:245,s9:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[65]} run data modify entity @s data.gomoku.win append value 65
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:45,s1:25,s2:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:85,s1:105,s2:125,s3:145,s4:165,s5:185,s6:205,s7:225,s8:245,s9:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:83,s1:101,s2:119,s3:137,s4:155,s5:173,s6:191,s7:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:47,s1:29,s2:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[65]} run data modify entity @s data.gomoku.win append value 65
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:83,s1:101,s2:119,s3:137,s4:155,s5:173,s6:191,s7:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:47,s1:29,s2:11}
