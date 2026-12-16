execute unless score #b261 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:260,s1:259,s2:258,s3:257,s4:256,s5:255,s6:254,s7:253,s8:252,s9:251,s10:250,s11:249,s12:248,s13:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:262,s1:263,s2:264,s3:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[261]} run data modify entity @s data.gomoku.win append value 261
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:260,s1:259,s2:258,s3:257,s4:256,s5:255,s6:254,s7:253,s8:252,s9:251,s10:250,s11:249,s12:248,s13:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:262,s1:263,s2:264,s3:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:242,s1:223,s2:204,s3:185,s4:166,s5:147,s6:128,s7:109,s8:90,s9:71,s10:52,s11:33,s12:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:280,s1:299,s2:318,s3:337,s4:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[261]} run data modify entity @s data.gomoku.win append value 261
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:242,s1:223,s2:204,s3:185,s4:166,s5:147,s6:128,s7:109,s8:90,s9:71,s10:52,s11:33,s12:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:280,s1:299,s2:318,s3:337,s4:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:241,s1:221,s2:201,s3:181,s4:161,s5:141,s6:121,s7:101,s8:81,s9:61,s10:41,s11:21,s12:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:281,s1:301,s2:321,s3:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[261]} run data modify entity @s data.gomoku.win append value 261
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:241,s1:221,s2:201,s3:181,s4:161,s5:141,s6:121,s7:101,s8:81,s9:61,s10:41,s11:21,s12:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:281,s1:301,s2:321,s3:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:279,s1:297,s2:315,s3:333,s4:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:243,s1:225,s2:207,s3:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[261]} run data modify entity @s data.gomoku.win append value 261
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:279,s1:297,s2:315,s3:333,s4:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:243,s1:225,s2:207,s3:189}
