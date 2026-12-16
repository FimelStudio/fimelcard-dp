execute unless score #b76 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:77,s1:78,s2:79,s3:80,s4:81,s5:82,s6:83,s7:84,s8:85,s9:86,s10:87,s11:88,s12:89,s13:90,s14:91,s15:92,s16:93,s17:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[76]} run data modify entity @s data.gomoku.win append value 76
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:77,s1:78,s2:79,s3:80,s4:81,s5:82,s6:83,s7:84,s8:85,s9:86,s10:87,s11:88,s12:89,s13:90,s14:91,s15:92,s16:93,s17:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:57,s1:38,s2:19,s3:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:95,s1:114,s2:133,s3:152,s4:171,s5:190,s6:209,s7:228,s8:247,s9:266,s10:285,s11:304,s12:323,s13:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[76]} run data modify entity @s data.gomoku.win append value 76
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:57,s1:38,s2:19,s3:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:95,s1:114,s2:133,s3:152,s4:171,s5:190,s6:209,s7:228,s8:247,s9:266,s10:285,s11:304,s12:323,s13:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:96,s1:116,s2:136,s3:156,s4:176,s5:196,s6:216,s7:236,s8:256,s9:276,s10:296,s11:316,s12:336,s13:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[76]} run data modify entity @s data.gomoku.win append value 76
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:96,s1:116,s2:136,s3:156,s4:176,s5:196,s6:216,s7:236,s8:256,s9:276,s10:296,s11:316,s12:336,s13:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:58,s1:40,s2:22,s3:4}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[76]} run data modify entity @s data.gomoku.win append value 76
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:58,s1:40,s2:22,s3:4}
