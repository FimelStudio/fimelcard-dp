execute unless score #b331 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:330,s1:329,s2:328,s3:327,s4:326,s5:325,s6:324,s7:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:332,s1:333,s2:334,s3:335,s4:336,s5:337,s6:338,s7:339,s8:340,s9:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[331]} run data modify entity @s data.gomoku.win append value 331
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:330,s1:329,s2:328,s3:327,s4:326,s5:325,s6:324,s7:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:332,s1:333,s2:334,s3:335,s4:336,s5:337,s6:338,s7:339,s8:340,s9:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:312,s1:293,s2:274,s3:255,s4:236,s5:217,s6:198,s7:179,s8:160,s9:141,s10:122,s11:103,s12:84,s13:65,s14:46,s15:27,s16:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[331]} run data modify entity @s data.gomoku.win append value 331
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:312,s1:293,s2:274,s3:255,s4:236,s5:217,s6:198,s7:179,s8:160,s9:141,s10:122,s11:103,s12:84,s13:65,s14:46,s15:27,s16:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:311,s1:291,s2:271,s3:251,s4:231,s5:211,s6:191,s7:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[331]} run data modify entity @s data.gomoku.win append value 331
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:311,s1:291,s2:271,s3:251,s4:231,s5:211,s6:191,s7:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:313,s1:295,s2:277,s3:259,s4:241,s5:223,s6:205,s7:187,s8:169,s9:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[331]} run data modify entity @s data.gomoku.win append value 331
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:313,s1:295,s2:277,s3:259,s4:241,s5:223,s6:205,s7:187,s8:169,s9:151}
