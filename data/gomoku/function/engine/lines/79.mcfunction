execute unless score #b79 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:78,s1:77,s2:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:80,s1:81,s2:82,s3:83,s4:84,s5:85,s6:86,s7:87,s8:88,s9:89,s10:90,s11:91,s12:92,s13:93,s14:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[79]} run data modify entity @s data.gomoku.win append value 79
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:78,s1:77,s2:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:80,s1:81,s2:82,s3:83,s4:84,s5:85,s6:86,s7:87,s8:88,s9:89,s10:90,s11:91,s12:92,s13:93,s14:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:60,s1:41,s2:22,s3:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:98,s1:117,s2:136,s3:155,s4:174,s5:193,s6:212,s7:231,s8:250,s9:269,s10:288,s11:307,s12:326,s13:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[79]} run data modify entity @s data.gomoku.win append value 79
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:60,s1:41,s2:22,s3:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:98,s1:117,s2:136,s3:155,s4:174,s5:193,s6:212,s7:231,s8:250,s9:269,s10:288,s11:307,s12:326,s13:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:59,s1:39,s2:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:99,s1:119,s2:139,s3:159,s4:179,s5:199,s6:219,s7:239,s8:259,s9:279,s10:299,s11:319,s12:339,s13:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[79]} run data modify entity @s data.gomoku.win append value 79
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:59,s1:39,s2:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:99,s1:119,s2:139,s3:159,s4:179,s5:199,s6:219,s7:239,s8:259,s9:279,s10:299,s11:319,s12:339,s13:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:97,s1:115,s2:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:61,s1:43,s2:25,s3:7}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[79]} run data modify entity @s data.gomoku.win append value 79
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:97,s1:115,s2:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:61,s1:43,s2:25,s3:7}
