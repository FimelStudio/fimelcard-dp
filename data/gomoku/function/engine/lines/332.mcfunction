execute unless score #b332 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:331,s1:330,s2:329,s3:328,s4:327,s5:326,s6:325,s7:324,s8:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:333,s1:334,s2:335,s3:336,s4:337,s5:338,s6:339,s7:340,s8:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[332]} run data modify entity @s data.gomoku.win append value 332
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:331,s1:330,s2:329,s3:328,s4:327,s5:326,s6:325,s7:324,s8:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:333,s1:334,s2:335,s3:336,s4:337,s5:338,s6:339,s7:340,s8:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:313,s1:294,s2:275,s3:256,s4:237,s5:218,s6:199,s7:180,s8:161,s9:142,s10:123,s11:104,s12:85,s13:66,s14:47,s15:28,s16:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[332]} run data modify entity @s data.gomoku.win append value 332
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:313,s1:294,s2:275,s3:256,s4:237,s5:218,s6:199,s7:180,s8:161,s9:142,s10:123,s11:104,s12:85,s13:66,s14:47,s15:28,s16:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:312,s1:292,s2:272,s3:252,s4:232,s5:212,s6:192,s7:172,s8:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[332]} run data modify entity @s data.gomoku.win append value 332
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:312,s1:292,s2:272,s3:252,s4:232,s5:212,s6:192,s7:172,s8:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:314,s1:296,s2:278,s3:260,s4:242,s5:224,s6:206,s7:188,s8:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[332]} run data modify entity @s data.gomoku.win append value 332
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:314,s1:296,s2:278,s3:260,s4:242,s5:224,s6:206,s7:188,s8:170}
