execute unless score #b67 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:66,s1:65,s2:64,s3:63,s4:62,s5:61,s6:60,s7:59,s8:58,s9:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:68,s1:69,s2:70,s3:71,s4:72,s5:73,s6:74,s7:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[67]} run data modify entity @s data.gomoku.win append value 67
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:66,s1:65,s2:64,s3:63,s4:62,s5:61,s6:60,s7:59,s8:58,s9:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:68,s1:69,s2:70,s3:71,s4:72,s5:73,s6:74,s7:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:48,s1:29,s2:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:86,s1:105,s2:124,s3:143,s4:162,s5:181,s6:200,s7:219,s8:238,s9:257,s10:276,s11:295,s12:314,s13:333,s14:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[67]} run data modify entity @s data.gomoku.win append value 67
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:48,s1:29,s2:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:86,s1:105,s2:124,s3:143,s4:162,s5:181,s6:200,s7:219,s8:238,s9:257,s10:276,s11:295,s12:314,s13:333,s14:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:47,s1:27,s2:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:87,s1:107,s2:127,s3:147,s4:167,s5:187,s6:207,s7:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[67]} run data modify entity @s data.gomoku.win append value 67
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:47,s1:27,s2:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:87,s1:107,s2:127,s3:147,s4:167,s5:187,s6:207,s7:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:85,s1:103,s2:121,s3:139,s4:157,s5:175,s6:193,s7:211,s8:229,s9:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:49,s1:31,s2:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[67]} run data modify entity @s data.gomoku.win append value 67
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:85,s1:103,s2:121,s3:139,s4:157,s5:175,s6:193,s7:211,s8:229,s9:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:49,s1:31,s2:13}
