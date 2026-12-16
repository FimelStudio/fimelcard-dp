execute unless score #b174 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:173,s1:172,s2:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:175,s1:176,s2:177,s3:178,s4:179,s5:180,s6:181,s7:182,s8:183,s9:184,s10:185,s11:186,s12:187,s13:188,s14:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[174]} run data modify entity @s data.gomoku.win append value 174
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:173,s1:172,s2:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:175,s1:176,s2:177,s3:178,s4:179,s5:180,s6:181,s7:182,s8:183,s9:184,s10:185,s11:186,s12:187,s13:188,s14:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:155,s1:136,s2:117,s3:98,s4:79,s5:60,s6:41,s7:22,s8:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:193,s1:212,s2:231,s3:250,s4:269,s5:288,s6:307,s7:326,s8:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[174]} run data modify entity @s data.gomoku.win append value 174
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:155,s1:136,s2:117,s3:98,s4:79,s5:60,s6:41,s7:22,s8:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:193,s1:212,s2:231,s3:250,s4:269,s5:288,s6:307,s7:326,s8:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:154,s1:134,s2:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:194,s1:214,s2:234,s3:254,s4:274,s5:294,s6:314,s7:334,s8:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[174]} run data modify entity @s data.gomoku.win append value 174
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:154,s1:134,s2:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:194,s1:214,s2:234,s3:254,s4:274,s5:294,s6:314,s7:334,s8:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:192,s1:210,s2:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:156,s1:138,s2:120,s3:102,s4:84,s5:66,s6:48,s7:30,s8:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[174]} run data modify entity @s data.gomoku.win append value 174
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:192,s1:210,s2:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:156,s1:138,s2:120,s3:102,s4:84,s5:66,s6:48,s7:30,s8:12}
