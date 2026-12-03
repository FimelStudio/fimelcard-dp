execute unless score #b214 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:213,s1:212,s2:211,s3:210,s4:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:215,s1:216,s2:217,s3:218,s4:219,s5:220,s6:221,s7:222,s8:223,s9:224,s10:225,s11:226,s12:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[214]} run data modify entity @s data.gomoku.win append value 214
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:213,s1:212,s2:211,s3:210,s4:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:215,s1:216,s2:217,s3:218,s4:219,s5:220,s6:221,s7:222,s8:223,s9:224,s10:225,s11:226,s12:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:195,s1:176,s2:157,s3:138,s4:119,s5:100,s6:81,s7:62,s8:43,s9:24,s10:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:233,s1:252,s2:271,s3:290,s4:309,s5:328,s6:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[214]} run data modify entity @s data.gomoku.win append value 214
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:195,s1:176,s2:157,s3:138,s4:119,s5:100,s6:81,s7:62,s8:43,s9:24,s10:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:233,s1:252,s2:271,s3:290,s4:309,s5:328,s6:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:194,s1:174,s2:154,s3:134,s4:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:234,s1:254,s2:274,s3:294,s4:314,s5:334,s6:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[214]} run data modify entity @s data.gomoku.win append value 214
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:194,s1:174,s2:154,s3:134,s4:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:234,s1:254,s2:274,s3:294,s4:314,s5:334,s6:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:232,s1:250,s2:268,s3:286,s4:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:196,s1:178,s2:160,s3:142,s4:124,s5:106,s6:88,s7:70,s8:52,s9:34,s10:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[214]} run data modify entity @s data.gomoku.win append value 214
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:232,s1:250,s2:268,s3:286,s4:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:196,s1:178,s2:160,s3:142,s4:124,s5:106,s6:88,s7:70,s8:52,s9:34,s10:16}
