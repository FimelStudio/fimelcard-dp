execute unless score #b217 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:216,s1:215,s2:214,s3:213,s4:212,s5:211,s6:210,s7:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:218,s1:219,s2:220,s3:221,s4:222,s5:223,s6:224,s7:225,s8:226,s9:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[217]} run data modify entity @s data.gomoku.win append value 217
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:216,s1:215,s2:214,s3:213,s4:212,s5:211,s6:210,s7:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:218,s1:219,s2:220,s3:221,s4:222,s5:223,s6:224,s7:225,s8:226,s9:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:198,s1:179,s2:160,s3:141,s4:122,s5:103,s6:84,s7:65,s8:46,s9:27,s10:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:236,s1:255,s2:274,s3:293,s4:312,s5:331,s6:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[217]} run data modify entity @s data.gomoku.win append value 217
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:198,s1:179,s2:160,s3:141,s4:122,s5:103,s6:84,s7:65,s8:46,s9:27,s10:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:236,s1:255,s2:274,s3:293,s4:312,s5:331,s6:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:197,s1:177,s2:157,s3:137,s4:117,s5:97,s6:77,s7:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:237,s1:257,s2:277,s3:297,s4:317,s5:337,s6:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[217]} run data modify entity @s data.gomoku.win append value 217
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:197,s1:177,s2:157,s3:137,s4:117,s5:97,s6:77,s7:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:237,s1:257,s2:277,s3:297,s4:317,s5:337,s6:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:235,s1:253,s2:271,s3:289,s4:307,s5:325,s6:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:199,s1:181,s2:163,s3:145,s4:127,s5:109,s6:91,s7:73,s8:55,s9:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[217]} run data modify entity @s data.gomoku.win append value 217
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:235,s1:253,s2:271,s3:289,s4:307,s5:325,s6:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:199,s1:181,s2:163,s3:145,s4:127,s5:109,s6:91,s7:73,s8:55,s9:37}
