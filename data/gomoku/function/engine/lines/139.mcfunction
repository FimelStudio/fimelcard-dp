execute unless score #b139 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:138,s1:137,s2:136,s3:135,s4:134,s5:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:140,s1:141,s2:142,s3:143,s4:144,s5:145,s6:146,s7:147,s8:148,s9:149,s10:150,s11:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[139]} run data modify entity @s data.gomoku.win append value 139
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:138,s1:137,s2:136,s3:135,s4:134,s5:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:140,s1:141,s2:142,s3:143,s4:144,s5:145,s6:146,s7:147,s8:148,s9:149,s10:150,s11:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:120,s1:101,s2:82,s3:63,s4:44,s5:25,s6:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:158,s1:177,s2:196,s3:215,s4:234,s5:253,s6:272,s7:291,s8:310,s9:329,s10:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[139]} run data modify entity @s data.gomoku.win append value 139
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:120,s1:101,s2:82,s3:63,s4:44,s5:25,s6:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:158,s1:177,s2:196,s3:215,s4:234,s5:253,s6:272,s7:291,s8:310,s9:329,s10:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:119,s1:99,s2:79,s3:59,s4:39,s5:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:159,s1:179,s2:199,s3:219,s4:239,s5:259,s6:279,s7:299,s8:319,s9:339,s10:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[139]} run data modify entity @s data.gomoku.win append value 139
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:119,s1:99,s2:79,s3:59,s4:39,s5:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:159,s1:179,s2:199,s3:219,s4:239,s5:259,s6:279,s7:299,s8:319,s9:339,s10:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:157,s1:175,s2:193,s3:211,s4:229,s5:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:121,s1:103,s2:85,s3:67,s4:49,s5:31,s6:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[139]} run data modify entity @s data.gomoku.win append value 139
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:157,s1:175,s2:193,s3:211,s4:229,s5:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:121,s1:103,s2:85,s3:67,s4:49,s5:31,s6:13}
