execute unless score #b237 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:236,s1:235,s2:234,s3:233,s4:232,s5:231,s6:230,s7:229,s8:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:238,s1:239,s2:240,s3:241,s4:242,s5:243,s6:244,s7:245,s8:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[237]} run data modify entity @s data.gomoku.win append value 237
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:236,s1:235,s2:234,s3:233,s4:232,s5:231,s6:230,s7:229,s8:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:238,s1:239,s2:240,s3:241,s4:242,s5:243,s6:244,s7:245,s8:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:218,s1:199,s2:180,s3:161,s4:142,s5:123,s6:104,s7:85,s8:66,s9:47,s10:28,s11:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:256,s1:275,s2:294,s3:313,s4:332,s5:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[237]} run data modify entity @s data.gomoku.win append value 237
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:218,s1:199,s2:180,s3:161,s4:142,s5:123,s6:104,s7:85,s8:66,s9:47,s10:28,s11:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:256,s1:275,s2:294,s3:313,s4:332,s5:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:217,s1:197,s2:177,s3:157,s4:137,s5:117,s6:97,s7:77,s8:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:257,s1:277,s2:297,s3:317,s4:337,s5:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[237]} run data modify entity @s data.gomoku.win append value 237
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:217,s1:197,s2:177,s3:157,s4:137,s5:117,s6:97,s7:77,s8:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:257,s1:277,s2:297,s3:317,s4:337,s5:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:255,s1:273,s2:291,s3:309,s4:327,s5:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:219,s1:201,s2:183,s3:165,s4:147,s5:129,s6:111,s7:93,s8:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[237]} run data modify entity @s data.gomoku.win append value 237
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:255,s1:273,s2:291,s3:309,s4:327,s5:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:219,s1:201,s2:183,s3:165,s4:147,s5:129,s6:111,s7:93,s8:75}
