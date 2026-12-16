execute unless score #b17 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:16,s1:15,s2:14,s3:13,s4:12,s5:11,s6:10,s7:9,s8:8,s9:7,s10:6,s11:5,s12:4,s13:3,s14:2,s15:1,s16:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[17]} run data modify entity @s data.gomoku.win append value 17
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:16,s1:15,s2:14,s3:13,s4:12,s5:11,s6:10,s7:9,s8:8,s9:7,s10:6,s11:5,s12:4,s13:3,s14:2,s15:1,s16:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:36,s1:55,s2:74,s3:93,s4:112,s5:131,s6:150,s7:169,s8:188,s9:207,s10:226,s11:245,s12:264,s13:283,s14:302,s15:321,s16:340,s17:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[17]} run data modify entity @s data.gomoku.win append value 17
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:36,s1:55,s2:74,s3:93,s4:112,s5:131,s6:150,s7:169,s8:188,s9:207,s10:226,s11:245,s12:264,s13:283,s14:302,s15:321,s16:340,s17:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[17]} run data modify entity @s data.gomoku.win append value 17
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:35,s1:53,s2:71,s3:89,s4:107,s5:125,s6:143,s7:161,s8:179,s9:197,s10:215,s11:233,s12:251,s13:269,s14:287,s15:305,s16:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[17]} run data modify entity @s data.gomoku.win append value 17
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:35,s1:53,s2:71,s3:89,s4:107,s5:125,s6:143,s7:161,s8:179,s9:197,s10:215,s11:233,s12:251,s13:269,s14:287,s15:305,s16:323}
