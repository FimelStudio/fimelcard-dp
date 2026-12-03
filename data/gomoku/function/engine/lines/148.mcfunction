execute unless score #b148 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:147,s1:146,s2:145,s3:144,s4:143,s5:142,s6:141,s7:140,s8:139,s9:138,s10:137,s11:136,s12:135,s13:134,s14:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:149,s1:150,s2:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[148]} run data modify entity @s data.gomoku.win append value 148
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:147,s1:146,s2:145,s3:144,s4:143,s5:142,s6:141,s7:140,s8:139,s9:138,s10:137,s11:136,s12:135,s13:134,s14:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:149,s1:150,s2:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:129,s1:110,s2:91,s3:72,s4:53,s5:34,s6:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:167,s1:186,s2:205,s3:224,s4:243,s5:262,s6:281,s7:300,s8:319,s9:338,s10:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[148]} run data modify entity @s data.gomoku.win append value 148
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:129,s1:110,s2:91,s3:72,s4:53,s5:34,s6:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:167,s1:186,s2:205,s3:224,s4:243,s5:262,s6:281,s7:300,s8:319,s9:338,s10:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:128,s1:108,s2:88,s3:68,s4:48,s5:28,s6:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:168,s1:188,s2:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[148]} run data modify entity @s data.gomoku.win append value 148
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:128,s1:108,s2:88,s3:68,s4:48,s5:28,s6:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:168,s1:188,s2:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:166,s1:184,s2:202,s3:220,s4:238,s5:256,s6:274,s7:292,s8:310,s9:328,s10:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:130,s1:112,s2:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[148]} run data modify entity @s data.gomoku.win append value 148
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:166,s1:184,s2:202,s3:220,s4:238,s5:256,s6:274,s7:292,s8:310,s9:328,s10:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:130,s1:112,s2:94}
