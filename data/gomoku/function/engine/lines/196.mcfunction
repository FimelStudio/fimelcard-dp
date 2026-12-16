execute unless score #b196 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:195,s1:194,s2:193,s3:192,s4:191,s5:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:197,s1:198,s2:199,s3:200,s4:201,s5:202,s6:203,s7:204,s8:205,s9:206,s10:207,s11:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[196]} run data modify entity @s data.gomoku.win append value 196
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:195,s1:194,s2:193,s3:192,s4:191,s5:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:197,s1:198,s2:199,s3:200,s4:201,s5:202,s6:203,s7:204,s8:205,s9:206,s10:207,s11:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:177,s1:158,s2:139,s3:120,s4:101,s5:82,s6:63,s7:44,s8:25,s9:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:215,s1:234,s2:253,s3:272,s4:291,s5:310,s6:329,s7:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[196]} run data modify entity @s data.gomoku.win append value 196
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:177,s1:158,s2:139,s3:120,s4:101,s5:82,s6:63,s7:44,s8:25,s9:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:215,s1:234,s2:253,s3:272,s4:291,s5:310,s6:329,s7:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:176,s1:156,s2:136,s3:116,s4:96,s5:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:216,s1:236,s2:256,s3:276,s4:296,s5:316,s6:336,s7:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[196]} run data modify entity @s data.gomoku.win append value 196
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:176,s1:156,s2:136,s3:116,s4:96,s5:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:216,s1:236,s2:256,s3:276,s4:296,s5:316,s6:336,s7:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:214,s1:232,s2:250,s3:268,s4:286,s5:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:178,s1:160,s2:142,s3:124,s4:106,s5:88,s6:70,s7:52,s8:34,s9:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[196]} run data modify entity @s data.gomoku.win append value 196
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:214,s1:232,s2:250,s3:268,s4:286,s5:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:178,s1:160,s2:142,s3:124,s4:106,s5:88,s6:70,s7:52,s8:34,s9:16}
