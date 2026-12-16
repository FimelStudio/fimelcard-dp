execute unless score #b253 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:252,s1:251,s2:250,s3:249,s4:248,s5:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:254,s1:255,s2:256,s3:257,s4:258,s5:259,s6:260,s7:261,s8:262,s9:263,s10:264,s11:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[253]} run data modify entity @s data.gomoku.win append value 253
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:252,s1:251,s2:250,s3:249,s4:248,s5:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:254,s1:255,s2:256,s3:257,s4:258,s5:259,s6:260,s7:261,s8:262,s9:263,s10:264,s11:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:234,s1:215,s2:196,s3:177,s4:158,s5:139,s6:120,s7:101,s8:82,s9:63,s10:44,s11:25,s12:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:272,s1:291,s2:310,s3:329,s4:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[253]} run data modify entity @s data.gomoku.win append value 253
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:234,s1:215,s2:196,s3:177,s4:158,s5:139,s6:120,s7:101,s8:82,s9:63,s10:44,s11:25,s12:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:272,s1:291,s2:310,s3:329,s4:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:233,s1:213,s2:193,s3:173,s4:153,s5:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:273,s1:293,s2:313,s3:333,s4:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[253]} run data modify entity @s data.gomoku.win append value 253
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:233,s1:213,s2:193,s3:173,s4:153,s5:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:273,s1:293,s2:313,s3:333,s4:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:271,s1:289,s2:307,s3:325,s4:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:235,s1:217,s2:199,s3:181,s4:163,s5:145,s6:127,s7:109,s8:91,s9:73,s10:55,s11:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[253]} run data modify entity @s data.gomoku.win append value 253
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:271,s1:289,s2:307,s3:325,s4:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:235,s1:217,s2:199,s3:181,s4:163,s5:145,s6:127,s7:109,s8:91,s9:73,s10:55,s11:37}
