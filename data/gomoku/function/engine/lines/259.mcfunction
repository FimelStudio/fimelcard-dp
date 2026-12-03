execute unless score #b259 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:258,s1:257,s2:256,s3:255,s4:254,s5:253,s6:252,s7:251,s8:250,s9:249,s10:248,s11:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:260,s1:261,s2:262,s3:263,s4:264,s5:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[259]} run data modify entity @s data.gomoku.win append value 259
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:258,s1:257,s2:256,s3:255,s4:254,s5:253,s6:252,s7:251,s8:250,s9:249,s10:248,s11:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:260,s1:261,s2:262,s3:263,s4:264,s5:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:240,s1:221,s2:202,s3:183,s4:164,s5:145,s6:126,s7:107,s8:88,s9:69,s10:50,s11:31,s12:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:278,s1:297,s2:316,s3:335,s4:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[259]} run data modify entity @s data.gomoku.win append value 259
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:240,s1:221,s2:202,s3:183,s4:164,s5:145,s6:126,s7:107,s8:88,s9:69,s10:50,s11:31,s12:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:278,s1:297,s2:316,s3:335,s4:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:239,s1:219,s2:199,s3:179,s4:159,s5:139,s6:119,s7:99,s8:79,s9:59,s10:39,s11:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:279,s1:299,s2:319,s3:339,s4:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[259]} run data modify entity @s data.gomoku.win append value 259
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:239,s1:219,s2:199,s3:179,s4:159,s5:139,s6:119,s7:99,s8:79,s9:59,s10:39,s11:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:279,s1:299,s2:319,s3:339,s4:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:277,s1:295,s2:313,s3:331,s4:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:241,s1:223,s2:205,s3:187,s4:169,s5:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[259]} run data modify entity @s data.gomoku.win append value 259
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:277,s1:295,s2:313,s3:331,s4:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:241,s1:223,s2:205,s3:187,s4:169,s5:151}
