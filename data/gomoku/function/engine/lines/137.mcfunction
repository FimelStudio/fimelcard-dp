execute unless score #b137 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:136,s1:135,s2:134,s3:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:138,s1:139,s2:140,s3:141,s4:142,s5:143,s6:144,s7:145,s8:146,s9:147,s10:148,s11:149,s12:150,s13:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[137]} run data modify entity @s data.gomoku.win append value 137
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:136,s1:135,s2:134,s3:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:138,s1:139,s2:140,s3:141,s4:142,s5:143,s6:144,s7:145,s8:146,s9:147,s10:148,s11:149,s12:150,s13:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:118,s1:99,s2:80,s3:61,s4:42,s5:23,s6:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:156,s1:175,s2:194,s3:213,s4:232,s5:251,s6:270,s7:289,s8:308,s9:327,s10:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[137]} run data modify entity @s data.gomoku.win append value 137
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:118,s1:99,s2:80,s3:61,s4:42,s5:23,s6:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:156,s1:175,s2:194,s3:213,s4:232,s5:251,s6:270,s7:289,s8:308,s9:327,s10:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:117,s1:97,s2:77,s3:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:157,s1:177,s2:197,s3:217,s4:237,s5:257,s6:277,s7:297,s8:317,s9:337,s10:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[137]} run data modify entity @s data.gomoku.win append value 137
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:117,s1:97,s2:77,s3:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:157,s1:177,s2:197,s3:217,s4:237,s5:257,s6:277,s7:297,s8:317,s9:337,s10:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:155,s1:173,s2:191,s3:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:119,s1:101,s2:83,s3:65,s4:47,s5:29,s6:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[137]} run data modify entity @s data.gomoku.win append value 137
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:155,s1:173,s2:191,s3:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:119,s1:101,s2:83,s3:65,s4:47,s5:29,s6:11}
