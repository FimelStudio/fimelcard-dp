execute unless score #b70 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:69,s1:68,s2:67,s3:66,s4:65,s5:64,s6:63,s7:62,s8:61,s9:60,s10:59,s11:58,s12:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:71,s1:72,s2:73,s3:74,s4:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[70]} run data modify entity @s data.gomoku.win append value 70
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:69,s1:68,s2:67,s3:66,s4:65,s5:64,s6:63,s7:62,s8:61,s9:60,s10:59,s11:58,s12:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:71,s1:72,s2:73,s3:74,s4:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:51,s1:32,s2:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:89,s1:108,s2:127,s3:146,s4:165,s5:184,s6:203,s7:222,s8:241,s9:260,s10:279,s11:298,s12:317,s13:336,s14:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[70]} run data modify entity @s data.gomoku.win append value 70
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:51,s1:32,s2:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:89,s1:108,s2:127,s3:146,s4:165,s5:184,s6:203,s7:222,s8:241,s9:260,s10:279,s11:298,s12:317,s13:336,s14:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:50,s1:30,s2:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:90,s1:110,s2:130,s3:150,s4:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[70]} run data modify entity @s data.gomoku.win append value 70
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:50,s1:30,s2:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:90,s1:110,s2:130,s3:150,s4:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:88,s1:106,s2:124,s3:142,s4:160,s5:178,s6:196,s7:214,s8:232,s9:250,s10:268,s11:286,s12:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:52,s1:34,s2:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[70]} run data modify entity @s data.gomoku.win append value 70
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:88,s1:106,s2:124,s3:142,s4:160,s5:178,s6:196,s7:214,s8:232,s9:250,s10:268,s11:286,s12:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:52,s1:34,s2:16}
