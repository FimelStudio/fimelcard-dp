execute unless score #b140 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:139,s1:138,s2:137,s3:136,s4:135,s5:134,s6:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:141,s1:142,s2:143,s3:144,s4:145,s5:146,s6:147,s7:148,s8:149,s9:150,s10:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[140]} run data modify entity @s data.gomoku.win append value 140
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:139,s1:138,s2:137,s3:136,s4:135,s5:134,s6:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:141,s1:142,s2:143,s3:144,s4:145,s5:146,s6:147,s7:148,s8:149,s9:150,s10:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:121,s1:102,s2:83,s3:64,s4:45,s5:26,s6:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:159,s1:178,s2:197,s3:216,s4:235,s5:254,s6:273,s7:292,s8:311,s9:330,s10:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[140]} run data modify entity @s data.gomoku.win append value 140
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:121,s1:102,s2:83,s3:64,s4:45,s5:26,s6:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:159,s1:178,s2:197,s3:216,s4:235,s5:254,s6:273,s7:292,s8:311,s9:330,s10:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:120,s1:100,s2:80,s3:60,s4:40,s5:20,s6:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:160,s1:180,s2:200,s3:220,s4:240,s5:260,s6:280,s7:300,s8:320,s9:340,s10:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[140]} run data modify entity @s data.gomoku.win append value 140
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:120,s1:100,s2:80,s3:60,s4:40,s5:20,s6:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:160,s1:180,s2:200,s3:220,s4:240,s5:260,s6:280,s7:300,s8:320,s9:340,s10:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:158,s1:176,s2:194,s3:212,s4:230,s5:248,s6:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:122,s1:104,s2:86,s3:68,s4:50,s5:32,s6:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[140]} run data modify entity @s data.gomoku.win append value 140
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:158,s1:176,s2:194,s3:212,s4:230,s5:248,s6:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:122,s1:104,s2:86,s3:68,s4:50,s5:32,s6:14}
