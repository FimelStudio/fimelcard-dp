execute unless score #b93 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:92,s1:91,s2:90,s3:89,s4:88,s5:87,s6:86,s7:85,s8:84,s9:83,s10:82,s11:81,s12:80,s13:79,s14:78,s15:77,s16:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[93]} run data modify entity @s data.gomoku.win append value 93
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:92,s1:91,s2:90,s3:89,s4:88,s5:87,s6:86,s7:85,s8:84,s9:83,s10:82,s11:81,s12:80,s13:79,s14:78,s15:77,s16:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:74,s1:55,s2:36,s3:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:112,s1:131,s2:150,s3:169,s4:188,s5:207,s6:226,s7:245,s8:264,s9:283,s10:302,s11:321,s12:340,s13:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[93]} run data modify entity @s data.gomoku.win append value 93
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:74,s1:55,s2:36,s3:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:112,s1:131,s2:150,s3:169,s4:188,s5:207,s6:226,s7:245,s8:264,s9:283,s10:302,s11:321,s12:340,s13:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:73,s1:53,s2:33,s3:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[93]} run data modify entity @s data.gomoku.win append value 93
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:73,s1:53,s2:33,s3:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:111,s1:129,s2:147,s3:165,s4:183,s5:201,s6:219,s7:237,s8:255,s9:273,s10:291,s11:309,s12:327,s13:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[93]} run data modify entity @s data.gomoku.win append value 93
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:111,s1:129,s2:147,s3:165,s4:183,s5:201,s6:219,s7:237,s8:255,s9:273,s10:291,s11:309,s12:327,s13:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:75}
