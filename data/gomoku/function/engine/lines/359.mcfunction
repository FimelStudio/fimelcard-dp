execute unless score #b359 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:358,s1:357,s2:356,s3:355,s4:354,s5:353,s6:352,s7:351,s8:350,s9:349,s10:348,s11:347,s12:346,s13:345,s14:344,s15:343,s16:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[359]} run data modify entity @s data.gomoku.win append value 359
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:358,s1:357,s2:356,s3:355,s4:354,s5:353,s6:352,s7:351,s8:350,s9:349,s10:348,s11:347,s12:346,s13:345,s14:344,s15:343,s16:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:340,s1:321,s2:302,s3:283,s4:264,s5:245,s6:226,s7:207,s8:188,s9:169,s10:150,s11:131,s12:112,s13:93,s14:74,s15:55,s16:36,s17:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[359]} run data modify entity @s data.gomoku.win append value 359
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:340,s1:321,s2:302,s3:283,s4:264,s5:245,s6:226,s7:207,s8:188,s9:169,s10:150,s11:131,s12:112,s13:93,s14:74,s15:55,s16:36,s17:17}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:339,s1:319,s2:299,s3:279,s4:259,s5:239,s6:219,s7:199,s8:179,s9:159,s10:139,s11:119,s12:99,s13:79,s14:59,s15:39,s16:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[359]} run data modify entity @s data.gomoku.win append value 359
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:339,s1:319,s2:299,s3:279,s4:259,s5:239,s6:219,s7:199,s8:179,s9:159,s10:139,s11:119,s12:99,s13:79,s14:59,s15:39,s16:19}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[359]} run data modify entity @s data.gomoku.win append value 359
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:341}
