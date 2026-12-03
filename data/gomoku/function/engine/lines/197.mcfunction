execute unless score #b197 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:196,s1:195,s2:194,s3:193,s4:192,s5:191,s6:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:198,s1:199,s2:200,s3:201,s4:202,s5:203,s6:204,s7:205,s8:206,s9:207,s10:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[197]} run data modify entity @s data.gomoku.win append value 197
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:196,s1:195,s2:194,s3:193,s4:192,s5:191,s6:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:198,s1:199,s2:200,s3:201,s4:202,s5:203,s6:204,s7:205,s8:206,s9:207,s10:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:178,s1:159,s2:140,s3:121,s4:102,s5:83,s6:64,s7:45,s8:26,s9:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:216,s1:235,s2:254,s3:273,s4:292,s5:311,s6:330,s7:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[197]} run data modify entity @s data.gomoku.win append value 197
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:178,s1:159,s2:140,s3:121,s4:102,s5:83,s6:64,s7:45,s8:26,s9:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:216,s1:235,s2:254,s3:273,s4:292,s5:311,s6:330,s7:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:177,s1:157,s2:137,s3:117,s4:97,s5:77,s6:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:217,s1:237,s2:257,s3:277,s4:297,s5:317,s6:337,s7:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[197]} run data modify entity @s data.gomoku.win append value 197
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:177,s1:157,s2:137,s3:117,s4:97,s5:77,s6:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:217,s1:237,s2:257,s3:277,s4:297,s5:317,s6:337,s7:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:215,s1:233,s2:251,s3:269,s4:287,s5:305,s6:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:179,s1:161,s2:143,s3:125,s4:107,s5:89,s6:71,s7:53,s8:35,s9:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[197]} run data modify entity @s data.gomoku.win append value 197
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:215,s1:233,s2:251,s3:269,s4:287,s5:305,s6:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:179,s1:161,s2:143,s3:125,s4:107,s5:89,s6:71,s7:53,s8:35,s9:17}
