execute unless score #b142 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:141,s1:140,s2:139,s3:138,s4:137,s5:136,s6:135,s7:134,s8:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:143,s1:144,s2:145,s3:146,s4:147,s5:148,s6:149,s7:150,s8:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[142]} run data modify entity @s data.gomoku.win append value 142
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:141,s1:140,s2:139,s3:138,s4:137,s5:136,s6:135,s7:134,s8:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:143,s1:144,s2:145,s3:146,s4:147,s5:148,s6:149,s7:150,s8:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:123,s1:104,s2:85,s3:66,s4:47,s5:28,s6:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:161,s1:180,s2:199,s3:218,s4:237,s5:256,s6:275,s7:294,s8:313,s9:332,s10:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[142]} run data modify entity @s data.gomoku.win append value 142
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:123,s1:104,s2:85,s3:66,s4:47,s5:28,s6:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:161,s1:180,s2:199,s3:218,s4:237,s5:256,s6:275,s7:294,s8:313,s9:332,s10:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:122,s1:102,s2:82,s3:62,s4:42,s5:22,s6:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:162,s1:182,s2:202,s3:222,s4:242,s5:262,s6:282,s7:302,s8:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[142]} run data modify entity @s data.gomoku.win append value 142
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:122,s1:102,s2:82,s3:62,s4:42,s5:22,s6:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:162,s1:182,s2:202,s3:222,s4:242,s5:262,s6:282,s7:302,s8:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:160,s1:178,s2:196,s3:214,s4:232,s5:250,s6:268,s7:286,s8:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:124,s1:106,s2:88,s3:70,s4:52,s5:34,s6:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[142]} run data modify entity @s data.gomoku.win append value 142
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:160,s1:178,s2:196,s3:214,s4:232,s5:250,s6:268,s7:286,s8:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:124,s1:106,s2:88,s3:70,s4:52,s5:34,s6:16}
