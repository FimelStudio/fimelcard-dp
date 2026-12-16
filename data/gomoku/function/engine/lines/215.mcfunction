execute unless score #b215 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:214,s1:213,s2:212,s3:211,s4:210,s5:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:216,s1:217,s2:218,s3:219,s4:220,s5:221,s6:222,s7:223,s8:224,s9:225,s10:226,s11:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[215]} run data modify entity @s data.gomoku.win append value 215
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:214,s1:213,s2:212,s3:211,s4:210,s5:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:216,s1:217,s2:218,s3:219,s4:220,s5:221,s6:222,s7:223,s8:224,s9:225,s10:226,s11:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:196,s1:177,s2:158,s3:139,s4:120,s5:101,s6:82,s7:63,s8:44,s9:25,s10:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:234,s1:253,s2:272,s3:291,s4:310,s5:329,s6:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[215]} run data modify entity @s data.gomoku.win append value 215
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:196,s1:177,s2:158,s3:139,s4:120,s5:101,s6:82,s7:63,s8:44,s9:25,s10:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:234,s1:253,s2:272,s3:291,s4:310,s5:329,s6:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:195,s1:175,s2:155,s3:135,s4:115,s5:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:235,s1:255,s2:275,s3:295,s4:315,s5:335,s6:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[215]} run data modify entity @s data.gomoku.win append value 215
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:195,s1:175,s2:155,s3:135,s4:115,s5:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:235,s1:255,s2:275,s3:295,s4:315,s5:335,s6:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:233,s1:251,s2:269,s3:287,s4:305,s5:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:197,s1:179,s2:161,s3:143,s4:125,s5:107,s6:89,s7:71,s8:53,s9:35,s10:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[215]} run data modify entity @s data.gomoku.win append value 215
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:233,s1:251,s2:269,s3:287,s4:305,s5:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:197,s1:179,s2:161,s3:143,s4:125,s5:107,s6:89,s7:71,s8:53,s9:35,s10:17}
