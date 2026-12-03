execute unless score #b151 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:150,s1:149,s2:148,s3:147,s4:146,s5:145,s6:144,s7:143,s8:142,s9:141,s10:140,s11:139,s12:138,s13:137,s14:136,s15:135,s16:134,s17:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[151]} run data modify entity @s data.gomoku.win append value 151
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:150,s1:149,s2:148,s3:147,s4:146,s5:145,s6:144,s7:143,s8:142,s9:141,s10:140,s11:139,s12:138,s13:137,s14:136,s15:135,s16:134,s17:133}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:132,s1:113,s2:94,s3:75,s4:56,s5:37,s6:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:170,s1:189,s2:208,s3:227,s4:246,s5:265,s6:284,s7:303,s8:322,s9:341,s10:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[151]} run data modify entity @s data.gomoku.win append value 151
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:132,s1:113,s2:94,s3:75,s4:56,s5:37,s6:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:170,s1:189,s2:208,s3:227,s4:246,s5:265,s6:284,s7:303,s8:322,s9:341,s10:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:131,s1:111,s2:91,s3:71,s4:51,s5:31,s6:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[151]} run data modify entity @s data.gomoku.win append value 151
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:131,s1:111,s2:91,s3:71,s4:51,s5:31,s6:11}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:169,s1:187,s2:205,s3:223,s4:241,s5:259,s6:277,s7:295,s8:313,s9:331,s10:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[151]} run data modify entity @s data.gomoku.win append value 151
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:169,s1:187,s2:205,s3:223,s4:241,s5:259,s6:277,s7:295,s8:313,s9:331,s10:349}
