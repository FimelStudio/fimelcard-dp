execute unless score #b251 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:250,s1:249,s2:248,s3:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:252,s1:253,s2:254,s3:255,s4:256,s5:257,s6:258,s7:259,s8:260,s9:261,s10:262,s11:263,s12:264,s13:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[251]} run data modify entity @s data.gomoku.win append value 251
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:250,s1:249,s2:248,s3:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:252,s1:253,s2:254,s3:255,s4:256,s5:257,s6:258,s7:259,s8:260,s9:261,s10:262,s11:263,s12:264,s13:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:232,s1:213,s2:194,s3:175,s4:156,s5:137,s6:118,s7:99,s8:80,s9:61,s10:42,s11:23,s12:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:270,s1:289,s2:308,s3:327,s4:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[251]} run data modify entity @s data.gomoku.win append value 251
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:232,s1:213,s2:194,s3:175,s4:156,s5:137,s6:118,s7:99,s8:80,s9:61,s10:42,s11:23,s12:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:270,s1:289,s2:308,s3:327,s4:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:231,s1:211,s2:191,s3:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:271,s1:291,s2:311,s3:331,s4:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[251]} run data modify entity @s data.gomoku.win append value 251
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:231,s1:211,s2:191,s3:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:271,s1:291,s2:311,s3:331,s4:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:269,s1:287,s2:305,s3:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:233,s1:215,s2:197,s3:179,s4:161,s5:143,s6:125,s7:107,s8:89,s9:71,s10:53,s11:35,s12:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[251]} run data modify entity @s data.gomoku.win append value 251
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:269,s1:287,s2:305,s3:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:233,s1:215,s2:197,s3:179,s4:161,s5:143,s6:125,s7:107,s8:89,s9:71,s10:53,s11:35,s12:17}
