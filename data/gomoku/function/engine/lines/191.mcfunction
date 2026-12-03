execute unless score #b191 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:192,s1:193,s2:194,s3:195,s4:196,s5:197,s6:198,s7:199,s8:200,s9:201,s10:202,s11:203,s12:204,s13:205,s14:206,s15:207,s16:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[191]} run data modify entity @s data.gomoku.win append value 191
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:192,s1:193,s2:194,s3:195,s4:196,s5:197,s6:198,s7:199,s8:200,s9:201,s10:202,s11:203,s12:204,s13:205,s14:206,s15:207,s16:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:172,s1:153,s2:134,s3:115,s4:96,s5:77,s6:58,s7:39,s8:20,s9:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:210,s1:229,s2:248,s3:267,s4:286,s5:305,s6:324,s7:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[191]} run data modify entity @s data.gomoku.win append value 191
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:172,s1:153,s2:134,s3:115,s4:96,s5:77,s6:58,s7:39,s8:20,s9:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:210,s1:229,s2:248,s3:267,s4:286,s5:305,s6:324,s7:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:211,s1:231,s2:251,s3:271,s4:291,s5:311,s6:331,s7:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[191]} run data modify entity @s data.gomoku.win append value 191
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:211,s1:231,s2:251,s3:271,s4:291,s5:311,s6:331,s7:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:173,s1:155,s2:137,s3:119,s4:101,s5:83,s6:65,s7:47,s8:29,s9:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[191]} run data modify entity @s data.gomoku.win append value 191
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:173,s1:155,s2:137,s3:119,s4:101,s5:83,s6:65,s7:47,s8:29,s9:11}
