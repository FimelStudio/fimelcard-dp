execute unless score #b89 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:88,s1:87,s2:86,s3:85,s4:84,s5:83,s6:82,s7:81,s8:80,s9:79,s10:78,s11:77,s12:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:90,s1:91,s2:92,s3:93,s4:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[89]} run data modify entity @s data.gomoku.win append value 89
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:88,s1:87,s2:86,s3:85,s4:84,s5:83,s6:82,s7:81,s8:80,s9:79,s10:78,s11:77,s12:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:90,s1:91,s2:92,s3:93,s4:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:70,s1:51,s2:32,s3:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:108,s1:127,s2:146,s3:165,s4:184,s5:203,s6:222,s7:241,s8:260,s9:279,s10:298,s11:317,s12:336,s13:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[89]} run data modify entity @s data.gomoku.win append value 89
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:70,s1:51,s2:32,s3:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:108,s1:127,s2:146,s3:165,s4:184,s5:203,s6:222,s7:241,s8:260,s9:279,s10:298,s11:317,s12:336,s13:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:69,s1:49,s2:29,s3:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:109,s1:129,s2:149,s3:169,s4:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[89]} run data modify entity @s data.gomoku.win append value 89
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:69,s1:49,s2:29,s3:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:109,s1:129,s2:149,s3:169,s4:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:107,s1:125,s2:143,s3:161,s4:179,s5:197,s6:215,s7:233,s8:251,s9:269,s10:287,s11:305,s12:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:71,s1:53,s2:35,s3:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[89]} run data modify entity @s data.gomoku.win append value 89
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:107,s1:125,s2:143,s3:161,s4:179,s5:197,s6:215,s7:233,s8:251,s9:269,s10:287,s11:305,s12:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:71,s1:53,s2:35,s3:17}
