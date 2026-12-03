execute unless score #b349 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:348,s1:347,s2:346,s3:345,s4:344,s5:343,s6:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:350,s1:351,s2:352,s3:353,s4:354,s5:355,s6:356,s7:357,s8:358,s9:359,s10:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[349]} run data modify entity @s data.gomoku.win append value 349
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:348,s1:347,s2:346,s3:345,s4:344,s5:343,s6:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:350,s1:351,s2:352,s3:353,s4:354,s5:355,s6:356,s7:357,s8:358,s9:359,s10:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:330,s1:311,s2:292,s3:273,s4:254,s5:235,s6:216,s7:197,s8:178,s9:159,s10:140,s11:121,s12:102,s13:83,s14:64,s15:45,s16:26,s17:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[349]} run data modify entity @s data.gomoku.win append value 349
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:330,s1:311,s2:292,s3:273,s4:254,s5:235,s6:216,s7:197,s8:178,s9:159,s10:140,s11:121,s12:102,s13:83,s14:64,s15:45,s16:26,s17:7}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:329,s1:309,s2:289,s3:269,s4:249,s5:229,s6:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[349]} run data modify entity @s data.gomoku.win append value 349
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:329,s1:309,s2:289,s3:269,s4:249,s5:229,s6:209}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:331,s1:313,s2:295,s3:277,s4:259,s5:241,s6:223,s7:205,s8:187,s9:169,s10:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[349]} run data modify entity @s data.gomoku.win append value 349
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:331,s1:313,s2:295,s3:277,s4:259,s5:241,s6:223,s7:205,s8:187,s9:169,s10:151}
