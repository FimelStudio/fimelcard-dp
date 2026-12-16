execute unless score #b351 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:350,s1:349,s2:348,s3:347,s4:346,s5:345,s6:344,s7:343,s8:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:352,s1:353,s2:354,s3:355,s4:356,s5:357,s6:358,s7:359,s8:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[351]} run data modify entity @s data.gomoku.win append value 351
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:350,s1:349,s2:348,s3:347,s4:346,s5:345,s6:344,s7:343,s8:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:352,s1:353,s2:354,s3:355,s4:356,s5:357,s6:358,s7:359,s8:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:332,s1:313,s2:294,s3:275,s4:256,s5:237,s6:218,s7:199,s8:180,s9:161,s10:142,s11:123,s12:104,s13:85,s14:66,s15:47,s16:28,s17:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[351]} run data modify entity @s data.gomoku.win append value 351
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:332,s1:313,s2:294,s3:275,s4:256,s5:237,s6:218,s7:199,s8:180,s9:161,s10:142,s11:123,s12:104,s13:85,s14:66,s15:47,s16:28,s17:9}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:331,s1:311,s2:291,s3:271,s4:251,s5:231,s6:211,s7:191,s8:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[351]} run data modify entity @s data.gomoku.win append value 351
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:331,s1:311,s2:291,s3:271,s4:251,s5:231,s6:211,s7:191,s8:171}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:333,s1:315,s2:297,s3:279,s4:261,s5:243,s6:225,s7:207,s8:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[351]} run data modify entity @s data.gomoku.win append value 351
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:333,s1:315,s2:297,s3:279,s4:261,s5:243,s6:225,s7:207,s8:189}
