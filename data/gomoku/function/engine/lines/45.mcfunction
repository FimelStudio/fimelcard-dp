execute unless score #b45 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:44,s1:43,s2:42,s3:41,s4:40,s5:39,s6:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:46,s1:47,s2:48,s3:49,s4:50,s5:51,s6:52,s7:53,s8:54,s9:55,s10:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[45]} run data modify entity @s data.gomoku.win append value 45
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:44,s1:43,s2:42,s3:41,s4:40,s5:39,s6:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:46,s1:47,s2:48,s3:49,s4:50,s5:51,s6:52,s7:53,s8:54,s9:55,s10:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:26,s1:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:64,s1:83,s2:102,s3:121,s4:140,s5:159,s6:178,s7:197,s8:216,s9:235,s10:254,s11:273,s12:292,s13:311,s14:330,s15:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[45]} run data modify entity @s data.gomoku.win append value 45
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:26,s1:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:64,s1:83,s2:102,s3:121,s4:140,s5:159,s6:178,s7:197,s8:216,s9:235,s10:254,s11:273,s12:292,s13:311,s14:330,s15:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:25,s1:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:65,s1:85,s2:105,s3:125,s4:145,s5:165,s6:185,s7:205,s8:225,s9:245,s10:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[45]} run data modify entity @s data.gomoku.win append value 45
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:25,s1:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:65,s1:85,s2:105,s3:125,s4:145,s5:165,s6:185,s7:205,s8:225,s9:245,s10:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:63,s1:81,s2:99,s3:117,s4:135,s5:153,s6:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:27,s1:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[45]} run data modify entity @s data.gomoku.win append value 45
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:63,s1:81,s2:99,s3:117,s4:135,s5:153,s6:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:27,s1:9}
