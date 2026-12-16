execute unless score #b235 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:234,s1:233,s2:232,s3:231,s4:230,s5:229,s6:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:236,s1:237,s2:238,s3:239,s4:240,s5:241,s6:242,s7:243,s8:244,s9:245,s10:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[235]} run data modify entity @s data.gomoku.win append value 235
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:234,s1:233,s2:232,s3:231,s4:230,s5:229,s6:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:236,s1:237,s2:238,s3:239,s4:240,s5:241,s6:242,s7:243,s8:244,s9:245,s10:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:216,s1:197,s2:178,s3:159,s4:140,s5:121,s6:102,s7:83,s8:64,s9:45,s10:26,s11:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:254,s1:273,s2:292,s3:311,s4:330,s5:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[235]} run data modify entity @s data.gomoku.win append value 235
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:216,s1:197,s2:178,s3:159,s4:140,s5:121,s6:102,s7:83,s8:64,s9:45,s10:26,s11:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:254,s1:273,s2:292,s3:311,s4:330,s5:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:215,s1:195,s2:175,s3:155,s4:135,s5:115,s6:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:255,s1:275,s2:295,s3:315,s4:335,s5:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[235]} run data modify entity @s data.gomoku.win append value 235
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:215,s1:195,s2:175,s3:155,s4:135,s5:115,s6:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:255,s1:275,s2:295,s3:315,s4:335,s5:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:253,s1:271,s2:289,s3:307,s4:325,s5:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:217,s1:199,s2:181,s3:163,s4:145,s5:127,s6:109,s7:91,s8:73,s9:55,s10:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[235]} run data modify entity @s data.gomoku.win append value 235
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:253,s1:271,s2:289,s3:307,s4:325,s5:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:217,s1:199,s2:181,s3:163,s4:145,s5:127,s6:109,s7:91,s8:73,s9:55,s10:37}
