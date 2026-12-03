execute unless score #b232 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:231,s1:230,s2:229,s3:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:233,s1:234,s2:235,s3:236,s4:237,s5:238,s6:239,s7:240,s8:241,s9:242,s10:243,s11:244,s12:245,s13:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[232]} run data modify entity @s data.gomoku.win append value 232
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:231,s1:230,s2:229,s3:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:233,s1:234,s2:235,s3:236,s4:237,s5:238,s6:239,s7:240,s8:241,s9:242,s10:243,s11:244,s12:245,s13:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:213,s1:194,s2:175,s3:156,s4:137,s5:118,s6:99,s7:80,s8:61,s9:42,s10:23,s11:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:251,s1:270,s2:289,s3:308,s4:327,s5:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[232]} run data modify entity @s data.gomoku.win append value 232
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:213,s1:194,s2:175,s3:156,s4:137,s5:118,s6:99,s7:80,s8:61,s9:42,s10:23,s11:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:251,s1:270,s2:289,s3:308,s4:327,s5:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:212,s1:192,s2:172,s3:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:252,s1:272,s2:292,s3:312,s4:332,s5:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[232]} run data modify entity @s data.gomoku.win append value 232
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:212,s1:192,s2:172,s3:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:252,s1:272,s2:292,s3:312,s4:332,s5:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:250,s1:268,s2:286,s3:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:214,s1:196,s2:178,s3:160,s4:142,s5:124,s6:106,s7:88,s8:70,s9:52,s10:34,s11:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[232]} run data modify entity @s data.gomoku.win append value 232
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:250,s1:268,s2:286,s3:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:214,s1:196,s2:178,s3:160,s4:142,s5:124,s6:106,s7:88,s8:70,s9:52,s10:34,s11:16}
