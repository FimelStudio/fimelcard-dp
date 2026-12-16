execute unless score #b71 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:70,s1:69,s2:68,s3:67,s4:66,s5:65,s6:64,s7:63,s8:62,s9:61,s10:60,s11:59,s12:58,s13:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:72,s1:73,s2:74,s3:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[71]} run data modify entity @s data.gomoku.win append value 71
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:70,s1:69,s2:68,s3:67,s4:66,s5:65,s6:64,s7:63,s8:62,s9:61,s10:60,s11:59,s12:58,s13:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:72,s1:73,s2:74,s3:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:52,s1:33,s2:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:90,s1:109,s2:128,s3:147,s4:166,s5:185,s6:204,s7:223,s8:242,s9:261,s10:280,s11:299,s12:318,s13:337,s14:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[71]} run data modify entity @s data.gomoku.win append value 71
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:52,s1:33,s2:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:90,s1:109,s2:128,s3:147,s4:166,s5:185,s6:204,s7:223,s8:242,s9:261,s10:280,s11:299,s12:318,s13:337,s14:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:51,s1:31,s2:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:91,s1:111,s2:131,s3:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[71]} run data modify entity @s data.gomoku.win append value 71
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:51,s1:31,s2:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:91,s1:111,s2:131,s3:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:89,s1:107,s2:125,s3:143,s4:161,s5:179,s6:197,s7:215,s8:233,s9:251,s10:269,s11:287,s12:305,s13:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:53,s1:35,s2:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[71]} run data modify entity @s data.gomoku.win append value 71
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:89,s1:107,s2:125,s3:143,s4:161,s5:179,s6:197,s7:215,s8:233,s9:251,s10:269,s11:287,s12:305,s13:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:53,s1:35,s2:17}
