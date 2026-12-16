execute unless score #b254 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:253,s1:252,s2:251,s3:250,s4:249,s5:248,s6:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:255,s1:256,s2:257,s3:258,s4:259,s5:260,s6:261,s7:262,s8:263,s9:264,s10:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[254]} run data modify entity @s data.gomoku.win append value 254
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:253,s1:252,s2:251,s3:250,s4:249,s5:248,s6:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:255,s1:256,s2:257,s3:258,s4:259,s5:260,s6:261,s7:262,s8:263,s9:264,s10:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:235,s1:216,s2:197,s3:178,s4:159,s5:140,s6:121,s7:102,s8:83,s9:64,s10:45,s11:26,s12:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:273,s1:292,s2:311,s3:330,s4:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[254]} run data modify entity @s data.gomoku.win append value 254
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:235,s1:216,s2:197,s3:178,s4:159,s5:140,s6:121,s7:102,s8:83,s9:64,s10:45,s11:26,s12:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:273,s1:292,s2:311,s3:330,s4:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:234,s1:214,s2:194,s3:174,s4:154,s5:134,s6:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:274,s1:294,s2:314,s3:334,s4:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[254]} run data modify entity @s data.gomoku.win append value 254
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:234,s1:214,s2:194,s3:174,s4:154,s5:134,s6:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:274,s1:294,s2:314,s3:334,s4:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:272,s1:290,s2:308,s3:326,s4:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:236,s1:218,s2:200,s3:182,s4:164,s5:146,s6:128,s7:110,s8:92,s9:74,s10:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[254]} run data modify entity @s data.gomoku.win append value 254
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:272,s1:290,s2:308,s3:326,s4:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:236,s1:218,s2:200,s3:182,s4:164,s5:146,s6:128,s7:110,s8:92,s9:74,s10:56}
