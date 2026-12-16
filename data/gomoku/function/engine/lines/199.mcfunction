execute unless score #b199 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:198,s1:197,s2:196,s3:195,s4:194,s5:193,s6:192,s7:191,s8:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:200,s1:201,s2:202,s3:203,s4:204,s5:205,s6:206,s7:207,s8:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[199]} run data modify entity @s data.gomoku.win append value 199
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:198,s1:197,s2:196,s3:195,s4:194,s5:193,s6:192,s7:191,s8:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:200,s1:201,s2:202,s3:203,s4:204,s5:205,s6:206,s7:207,s8:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:180,s1:161,s2:142,s3:123,s4:104,s5:85,s6:66,s7:47,s8:28,s9:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:218,s1:237,s2:256,s3:275,s4:294,s5:313,s6:332,s7:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[199]} run data modify entity @s data.gomoku.win append value 199
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:180,s1:161,s2:142,s3:123,s4:104,s5:85,s6:66,s7:47,s8:28,s9:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:218,s1:237,s2:256,s3:275,s4:294,s5:313,s6:332,s7:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:179,s1:159,s2:139,s3:119,s4:99,s5:79,s6:59,s7:39,s8:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:219,s1:239,s2:259,s3:279,s4:299,s5:319,s6:339,s7:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[199]} run data modify entity @s data.gomoku.win append value 199
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:179,s1:159,s2:139,s3:119,s4:99,s5:79,s6:59,s7:39,s8:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:219,s1:239,s2:259,s3:279,s4:299,s5:319,s6:339,s7:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:217,s1:235,s2:253,s3:271,s4:289,s5:307,s6:325,s7:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:181,s1:163,s2:145,s3:127,s4:109,s5:91,s6:73,s7:55,s8:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[199]} run data modify entity @s data.gomoku.win append value 199
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:217,s1:235,s2:253,s3:271,s4:289,s5:307,s6:325,s7:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:181,s1:163,s2:145,s3:127,s4:109,s5:91,s6:73,s7:55,s8:37}
