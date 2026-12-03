execute unless score #b341 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:340,s1:339,s2:338,s3:337,s4:336,s5:335,s6:334,s7:333,s8:332,s9:331,s10:330,s11:329,s12:328,s13:327,s14:326,s15:325,s16:324,s17:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[341]} run data modify entity @s data.gomoku.win append value 341
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:340,s1:339,s2:338,s3:337,s4:336,s5:335,s6:334,s7:333,s8:332,s9:331,s10:330,s11:329,s12:328,s13:327,s14:326,s15:325,s16:324,s17:323}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:322,s1:303,s2:284,s3:265,s4:246,s5:227,s6:208,s7:189,s8:170,s9:151,s10:132,s11:113,s12:94,s13:75,s14:56,s15:37,s16:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[341]} run data modify entity @s data.gomoku.win append value 341
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:322,s1:303,s2:284,s3:265,s4:246,s5:227,s6:208,s7:189,s8:170,s9:151,s10:132,s11:113,s12:94,s13:75,s14:56,s15:37,s16:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:321,s1:301,s2:281,s3:261,s4:241,s5:221,s6:201,s7:181,s8:161,s9:141,s10:121,s11:101,s12:81,s13:61,s14:41,s15:21,s16:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[341]} run data modify entity @s data.gomoku.win append value 341
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:321,s1:301,s2:281,s3:261,s4:241,s5:221,s6:201,s7:181,s8:161,s9:141,s10:121,s11:101,s12:81,s13:61,s14:41,s15:21,s16:1}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:359}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[341]} run data modify entity @s data.gomoku.win append value 341
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:359}
