execute unless score #b345 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:344,s1:343,s2:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:346,s1:347,s2:348,s3:349,s4:350,s5:351,s6:352,s7:353,s8:354,s9:355,s10:356,s11:357,s12:358,s13:359,s14:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[345]} run data modify entity @s data.gomoku.win append value 345
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:344,s1:343,s2:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:346,s1:347,s2:348,s3:349,s4:350,s5:351,s6:352,s7:353,s8:354,s9:355,s10:356,s11:357,s12:358,s13:359,s14:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:326,s1:307,s2:288,s3:269,s4:250,s5:231,s6:212,s7:193,s8:174,s9:155,s10:136,s11:117,s12:98,s13:79,s14:60,s15:41,s16:22,s17:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[345]} run data modify entity @s data.gomoku.win append value 345
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:326,s1:307,s2:288,s3:269,s4:250,s5:231,s6:212,s7:193,s8:174,s9:155,s10:136,s11:117,s12:98,s13:79,s14:60,s15:41,s16:22,s17:3}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:325,s1:305,s2:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[345]} run data modify entity @s data.gomoku.win append value 345
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:325,s1:305,s2:285}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:327,s1:309,s2:291,s3:273,s4:255,s5:237,s6:219,s7:201,s8:183,s9:165,s10:147,s11:129,s12:111,s13:93,s14:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[345]} run data modify entity @s data.gomoku.win append value 345
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:327,s1:309,s2:291,s3:273,s4:255,s5:237,s6:219,s7:201,s8:183,s9:165,s10:147,s11:129,s12:111,s13:93,s14:75}
