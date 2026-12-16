execute unless score #b213 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:212,s1:211,s2:210,s3:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:214,s1:215,s2:216,s3:217,s4:218,s5:219,s6:220,s7:221,s8:222,s9:223,s10:224,s11:225,s12:226,s13:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[213]} run data modify entity @s data.gomoku.win append value 213
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:212,s1:211,s2:210,s3:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:214,s1:215,s2:216,s3:217,s4:218,s5:219,s6:220,s7:221,s8:222,s9:223,s10:224,s11:225,s12:226,s13:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:194,s1:175,s2:156,s3:137,s4:118,s5:99,s6:80,s7:61,s8:42,s9:23,s10:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:232,s1:251,s2:270,s3:289,s4:308,s5:327,s6:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[213]} run data modify entity @s data.gomoku.win append value 213
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:194,s1:175,s2:156,s3:137,s4:118,s5:99,s6:80,s7:61,s8:42,s9:23,s10:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:232,s1:251,s2:270,s3:289,s4:308,s5:327,s6:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:193,s1:173,s2:153,s3:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:233,s1:253,s2:273,s3:293,s4:313,s5:333,s6:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[213]} run data modify entity @s data.gomoku.win append value 213
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:193,s1:173,s2:153,s3:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:233,s1:253,s2:273,s3:293,s4:313,s5:333,s6:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:231,s1:249,s2:267,s3:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:195,s1:177,s2:159,s3:141,s4:123,s5:105,s6:87,s7:69,s8:51,s9:33,s10:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[213]} run data modify entity @s data.gomoku.win append value 213
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:231,s1:249,s2:267,s3:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:195,s1:177,s2:159,s3:141,s4:123,s5:105,s6:87,s7:69,s8:51,s9:33,s10:15}
