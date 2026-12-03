execute unless score #b61 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:60,s1:59,s2:58,s3:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:62,s1:63,s2:64,s3:65,s4:66,s5:67,s6:68,s7:69,s8:70,s9:71,s10:72,s11:73,s12:74,s13:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[61]} run data modify entity @s data.gomoku.win append value 61
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:60,s1:59,s2:58,s3:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:62,s1:63,s2:64,s3:65,s4:66,s5:67,s6:68,s7:69,s8:70,s9:71,s10:72,s11:73,s12:74,s13:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:42,s1:23,s2:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:80,s1:99,s2:118,s3:137,s4:156,s5:175,s6:194,s7:213,s8:232,s9:251,s10:270,s11:289,s12:308,s13:327,s14:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[61]} run data modify entity @s data.gomoku.win append value 61
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:42,s1:23,s2:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:80,s1:99,s2:118,s3:137,s4:156,s5:175,s6:194,s7:213,s8:232,s9:251,s10:270,s11:289,s12:308,s13:327,s14:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:41,s1:21,s2:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:81,s1:101,s2:121,s3:141,s4:161,s5:181,s6:201,s7:221,s8:241,s9:261,s10:281,s11:301,s12:321,s13:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[61]} run data modify entity @s data.gomoku.win append value 61
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:41,s1:21,s2:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:81,s1:101,s2:121,s3:141,s4:161,s5:181,s6:201,s7:221,s8:241,s9:261,s10:281,s11:301,s12:321,s13:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:79,s1:97,s2:115,s3:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:43,s1:25,s2:7}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[61]} run data modify entity @s data.gomoku.win append value 61
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:79,s1:97,s2:115,s3:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:43,s1:25,s2:7}
