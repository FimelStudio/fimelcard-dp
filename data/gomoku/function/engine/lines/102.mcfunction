execute unless score #b102 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:101,s1:100,s2:99,s3:98,s4:97,s5:96,s6:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:103,s1:104,s2:105,s3:106,s4:107,s5:108,s6:109,s7:110,s8:111,s9:112,s10:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[102]} run data modify entity @s data.gomoku.win append value 102
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:101,s1:100,s2:99,s3:98,s4:97,s5:96,s6:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:103,s1:104,s2:105,s3:106,s4:107,s5:108,s6:109,s7:110,s8:111,s9:112,s10:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:83,s1:64,s2:45,s3:26,s4:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:121,s1:140,s2:159,s3:178,s4:197,s5:216,s6:235,s7:254,s8:273,s9:292,s10:311,s11:330,s12:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[102]} run data modify entity @s data.gomoku.win append value 102
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:83,s1:64,s2:45,s3:26,s4:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:121,s1:140,s2:159,s3:178,s4:197,s5:216,s6:235,s7:254,s8:273,s9:292,s10:311,s11:330,s12:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:82,s1:62,s2:42,s3:22,s4:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:122,s1:142,s2:162,s3:182,s4:202,s5:222,s6:242,s7:262,s8:282,s9:302,s10:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[102]} run data modify entity @s data.gomoku.win append value 102
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:82,s1:62,s2:42,s3:22,s4:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:122,s1:142,s2:162,s3:182,s4:202,s5:222,s6:242,s7:262,s8:282,s9:302,s10:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:120,s1:138,s2:156,s3:174,s4:192,s5:210,s6:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:84,s1:66,s2:48,s3:30,s4:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[102]} run data modify entity @s data.gomoku.win append value 102
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:120,s1:138,s2:156,s3:174,s4:192,s5:210,s6:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:84,s1:66,s2:48,s3:30,s4:12}
