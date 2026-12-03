execute unless score #b150 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:149,s1:148,s2:147,s3:146,s4:145,s5:144,s6:143,s7:142,s8:141,s9:140,s10:139,s11:138,s12:137,s13:136,s14:135,s15:134,s16:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[150]} run data modify entity @s data.gomoku.win append value 150
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:149,s1:148,s2:147,s3:146,s4:145,s5:144,s6:143,s7:142,s8:141,s9:140,s10:139,s11:138,s12:137,s13:136,s14:135,s15:134,s16:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:131,s1:112,s2:93,s3:74,s4:55,s5:36,s6:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:169,s1:188,s2:207,s3:226,s4:245,s5:264,s6:283,s7:302,s8:321,s9:340,s10:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[150]} run data modify entity @s data.gomoku.win append value 150
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:131,s1:112,s2:93,s3:74,s4:55,s5:36,s6:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:169,s1:188,s2:207,s3:226,s4:245,s5:264,s6:283,s7:302,s8:321,s9:340,s10:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:130,s1:110,s2:90,s3:70,s4:50,s5:30,s6:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[150]} run data modify entity @s data.gomoku.win append value 150
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:130,s1:110,s2:90,s3:70,s4:50,s5:30,s6:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:168,s1:186,s2:204,s3:222,s4:240,s5:258,s6:276,s7:294,s8:312,s9:330,s10:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[150]} run data modify entity @s data.gomoku.win append value 150
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:168,s1:186,s2:204,s3:222,s4:240,s5:258,s6:276,s7:294,s8:312,s9:330,s10:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:132}
