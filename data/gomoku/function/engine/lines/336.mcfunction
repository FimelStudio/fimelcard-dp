execute unless score #b336 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:335,s1:334,s2:333,s3:332,s4:331,s5:330,s6:329,s7:328,s8:327,s9:326,s10:325,s11:324,s12:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:337,s1:338,s2:339,s3:340,s4:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[336]} run data modify entity @s data.gomoku.win append value 336
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:335,s1:334,s2:333,s3:332,s4:331,s5:330,s6:329,s7:328,s8:327,s9:326,s10:325,s11:324,s12:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:337,s1:338,s2:339,s3:340,s4:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:317,s1:298,s2:279,s3:260,s4:241,s5:222,s6:203,s7:184,s8:165,s9:146,s10:127,s11:108,s12:89,s13:70,s14:51,s15:32,s16:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[336]} run data modify entity @s data.gomoku.win append value 336
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:317,s1:298,s2:279,s3:260,s4:241,s5:222,s6:203,s7:184,s8:165,s9:146,s10:127,s11:108,s12:89,s13:70,s14:51,s15:32,s16:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:316,s1:296,s2:276,s3:256,s4:236,s5:216,s6:196,s7:176,s8:156,s9:136,s10:116,s11:96,s12:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[336]} run data modify entity @s data.gomoku.win append value 336
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:316,s1:296,s2:276,s3:256,s4:236,s5:216,s6:196,s7:176,s8:156,s9:136,s10:116,s11:96,s12:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:354}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:318,s1:300,s2:282,s3:264,s4:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[336]} run data modify entity @s data.gomoku.win append value 336
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:354}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:318,s1:300,s2:282,s3:264,s4:246}
