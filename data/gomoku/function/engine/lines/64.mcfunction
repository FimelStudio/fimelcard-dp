execute unless score #b64 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:63,s1:62,s2:61,s3:60,s4:59,s5:58,s6:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:65,s1:66,s2:67,s3:68,s4:69,s5:70,s6:71,s7:72,s8:73,s9:74,s10:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[64]} run data modify entity @s data.gomoku.win append value 64
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:63,s1:62,s2:61,s3:60,s4:59,s5:58,s6:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:65,s1:66,s2:67,s3:68,s4:69,s5:70,s6:71,s7:72,s8:73,s9:74,s10:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:45,s1:26,s2:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:83,s1:102,s2:121,s3:140,s4:159,s5:178,s6:197,s7:216,s8:235,s9:254,s10:273,s11:292,s12:311,s13:330,s14:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[64]} run data modify entity @s data.gomoku.win append value 64
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:45,s1:26,s2:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:83,s1:102,s2:121,s3:140,s4:159,s5:178,s6:197,s7:216,s8:235,s9:254,s10:273,s11:292,s12:311,s13:330,s14:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:44,s1:24,s2:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:84,s1:104,s2:124,s3:144,s4:164,s5:184,s6:204,s7:224,s8:244,s9:264,s10:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[64]} run data modify entity @s data.gomoku.win append value 64
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:44,s1:24,s2:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:84,s1:104,s2:124,s3:144,s4:164,s5:184,s6:204,s7:224,s8:244,s9:264,s10:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:82,s1:100,s2:118,s3:136,s4:154,s5:172,s6:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:46,s1:28,s2:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[64]} run data modify entity @s data.gomoku.win append value 64
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:82,s1:100,s2:118,s3:136,s4:154,s5:172,s6:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:46,s1:28,s2:10}
