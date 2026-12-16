execute unless score #b147 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:146,s1:145,s2:144,s3:143,s4:142,s5:141,s6:140,s7:139,s8:138,s9:137,s10:136,s11:135,s12:134,s13:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:148,s1:149,s2:150,s3:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[147]} run data modify entity @s data.gomoku.win append value 147
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:146,s1:145,s2:144,s3:143,s4:142,s5:141,s6:140,s7:139,s8:138,s9:137,s10:136,s11:135,s12:134,s13:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:148,s1:149,s2:150,s3:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:128,s1:109,s2:90,s3:71,s4:52,s5:33,s6:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:166,s1:185,s2:204,s3:223,s4:242,s5:261,s6:280,s7:299,s8:318,s9:337,s10:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[147]} run data modify entity @s data.gomoku.win append value 147
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:128,s1:109,s2:90,s3:71,s4:52,s5:33,s6:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:166,s1:185,s2:204,s3:223,s4:242,s5:261,s6:280,s7:299,s8:318,s9:337,s10:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:127,s1:107,s2:87,s3:67,s4:47,s5:27,s6:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:167,s1:187,s2:207,s3:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[147]} run data modify entity @s data.gomoku.win append value 147
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:127,s1:107,s2:87,s3:67,s4:47,s5:27,s6:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:167,s1:187,s2:207,s3:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:165,s1:183,s2:201,s3:219,s4:237,s5:255,s6:273,s7:291,s8:309,s9:327,s10:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:129,s1:111,s2:93,s3:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[147]} run data modify entity @s data.gomoku.win append value 147
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:165,s1:183,s2:201,s3:219,s4:237,s5:255,s6:273,s7:291,s8:309,s9:327,s10:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:129,s1:111,s2:93,s3:75}
