execute unless score #b83 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:82,s1:81,s2:80,s3:79,s4:78,s5:77,s6:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:84,s1:85,s2:86,s3:87,s4:88,s5:89,s6:90,s7:91,s8:92,s9:93,s10:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[83]} run data modify entity @s data.gomoku.win append value 83
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:82,s1:81,s2:80,s3:79,s4:78,s5:77,s6:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:84,s1:85,s2:86,s3:87,s4:88,s5:89,s6:90,s7:91,s8:92,s9:93,s10:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:64,s1:45,s2:26,s3:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:102,s1:121,s2:140,s3:159,s4:178,s5:197,s6:216,s7:235,s8:254,s9:273,s10:292,s11:311,s12:330,s13:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[83]} run data modify entity @s data.gomoku.win append value 83
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:64,s1:45,s2:26,s3:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:102,s1:121,s2:140,s3:159,s4:178,s5:197,s6:216,s7:235,s8:254,s9:273,s10:292,s11:311,s12:330,s13:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:63,s1:43,s2:23,s3:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:103,s1:123,s2:143,s3:163,s4:183,s5:203,s6:223,s7:243,s8:263,s9:283,s10:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[83]} run data modify entity @s data.gomoku.win append value 83
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:63,s1:43,s2:23,s3:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:103,s1:123,s2:143,s3:163,s4:183,s5:203,s6:223,s7:243,s8:263,s9:283,s10:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:101,s1:119,s2:137,s3:155,s4:173,s5:191,s6:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:65,s1:47,s2:29,s3:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[83]} run data modify entity @s data.gomoku.win append value 83
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:101,s1:119,s2:137,s3:155,s4:173,s5:191,s6:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:65,s1:47,s2:29,s3:11}
