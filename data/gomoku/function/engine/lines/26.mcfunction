execute unless score #b26 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:25,s1:24,s2:23,s3:22,s4:21,s5:20,s6:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:27,s1:28,s2:29,s3:30,s4:31,s5:32,s6:33,s7:34,s8:35,s9:36,s10:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[26]} run data modify entity @s data.gomoku.win append value 26
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:25,s1:24,s2:23,s3:22,s4:21,s5:20,s6:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:27,s1:28,s2:29,s3:30,s4:31,s5:32,s6:33,s7:34,s8:35,s9:36,s10:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:45,s1:64,s2:83,s3:102,s4:121,s5:140,s6:159,s7:178,s8:197,s9:216,s10:235,s11:254,s12:273,s13:292,s14:311,s15:330,s16:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[26]} run data modify entity @s data.gomoku.win append value 26
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:45,s1:64,s2:83,s3:102,s4:121,s5:140,s6:159,s7:178,s8:197,s9:216,s10:235,s11:254,s12:273,s13:292,s14:311,s15:330,s16:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:46,s1:66,s2:86,s3:106,s4:126,s5:146,s6:166,s7:186,s8:206,s9:226,s10:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[26]} run data modify entity @s data.gomoku.win append value 26
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:46,s1:66,s2:86,s3:106,s4:126,s5:146,s6:166,s7:186,s8:206,s9:226,s10:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:44,s1:62,s2:80,s3:98,s4:116,s5:134,s6:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[26]} run data modify entity @s data.gomoku.win append value 26
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:44,s1:62,s2:80,s3:98,s4:116,s5:134,s6:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:8}
