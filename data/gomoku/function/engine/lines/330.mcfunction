execute unless score #b330 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:329,s1:328,s2:327,s3:326,s4:325,s5:324,s6:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:331,s1:332,s2:333,s3:334,s4:335,s5:336,s6:337,s7:338,s8:339,s9:340,s10:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[330]} run data modify entity @s data.gomoku.win append value 330
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:329,s1:328,s2:327,s3:326,s4:325,s5:324,s6:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:331,s1:332,s2:333,s3:334,s4:335,s5:336,s6:337,s7:338,s8:339,s9:340,s10:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:311,s1:292,s2:273,s3:254,s4:235,s5:216,s6:197,s7:178,s8:159,s9:140,s10:121,s11:102,s12:83,s13:64,s14:45,s15:26,s16:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[330]} run data modify entity @s data.gomoku.win append value 330
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:311,s1:292,s2:273,s3:254,s4:235,s5:216,s6:197,s7:178,s8:159,s9:140,s10:121,s11:102,s12:83,s13:64,s14:45,s15:26,s16:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:310,s1:290,s2:270,s3:250,s4:230,s5:210,s6:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[330]} run data modify entity @s data.gomoku.win append value 330
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:310,s1:290,s2:270,s3:250,s4:230,s5:210,s6:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:312,s1:294,s2:276,s3:258,s4:240,s5:222,s6:204,s7:186,s8:168,s9:150,s10:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[330]} run data modify entity @s data.gomoku.win append value 330
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:312,s1:294,s2:276,s3:258,s4:240,s5:222,s6:204,s7:186,s8:168,s9:150,s10:132}
