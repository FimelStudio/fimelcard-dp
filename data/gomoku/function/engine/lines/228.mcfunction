execute unless score #b228 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:229,s1:230,s2:231,s3:232,s4:233,s5:234,s6:235,s7:236,s8:237,s9:238,s10:239,s11:240,s12:241,s13:242,s14:243,s15:244,s16:245,s17:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[228]} run data modify entity @s data.gomoku.win append value 228
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:229,s1:230,s2:231,s3:232,s4:233,s5:234,s6:235,s7:236,s8:237,s9:238,s10:239,s11:240,s12:241,s13:242,s14:243,s15:244,s16:245,s17:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:209,s1:190,s2:171,s3:152,s4:133,s5:114,s6:95,s7:76,s8:57,s9:38,s10:19,s11:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:247,s1:266,s2:285,s3:304,s4:323,s5:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[228]} run data modify entity @s data.gomoku.win append value 228
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:209,s1:190,s2:171,s3:152,s4:133,s5:114,s6:95,s7:76,s8:57,s9:38,s10:19,s11:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:247,s1:266,s2:285,s3:304,s4:323,s5:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:248,s1:268,s2:288,s3:308,s4:328,s5:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[228]} run data modify entity @s data.gomoku.win append value 228
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:248,s1:268,s2:288,s3:308,s4:328,s5:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:210,s1:192,s2:174,s3:156,s4:138,s5:120,s6:102,s7:84,s8:66,s9:48,s10:30,s11:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[228]} run data modify entity @s data.gomoku.win append value 228
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:210,s1:192,s2:174,s3:156,s4:138,s5:120,s6:102,s7:84,s8:66,s9:48,s10:30,s11:12}
