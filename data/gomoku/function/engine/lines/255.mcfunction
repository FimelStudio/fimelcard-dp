execute unless score #b255 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:254,s1:253,s2:252,s3:251,s4:250,s5:249,s6:248,s7:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:256,s1:257,s2:258,s3:259,s4:260,s5:261,s6:262,s7:263,s8:264,s9:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[255]} run data modify entity @s data.gomoku.win append value 255
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:254,s1:253,s2:252,s3:251,s4:250,s5:249,s6:248,s7:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:256,s1:257,s2:258,s3:259,s4:260,s5:261,s6:262,s7:263,s8:264,s9:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:236,s1:217,s2:198,s3:179,s4:160,s5:141,s6:122,s7:103,s8:84,s9:65,s10:46,s11:27,s12:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:274,s1:293,s2:312,s3:331,s4:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[255]} run data modify entity @s data.gomoku.win append value 255
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:236,s1:217,s2:198,s3:179,s4:160,s5:141,s6:122,s7:103,s8:84,s9:65,s10:46,s11:27,s12:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:274,s1:293,s2:312,s3:331,s4:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:235,s1:215,s2:195,s3:175,s4:155,s5:135,s6:115,s7:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:275,s1:295,s2:315,s3:335,s4:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[255]} run data modify entity @s data.gomoku.win append value 255
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:235,s1:215,s2:195,s3:175,s4:155,s5:135,s6:115,s7:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:275,s1:295,s2:315,s3:335,s4:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:273,s1:291,s2:309,s3:327,s4:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:237,s1:219,s2:201,s3:183,s4:165,s5:147,s6:129,s7:111,s8:93,s9:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[255]} run data modify entity @s data.gomoku.win append value 255
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:273,s1:291,s2:309,s3:327,s4:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:237,s1:219,s2:201,s3:183,s4:165,s5:147,s6:129,s7:111,s8:93,s9:75}
