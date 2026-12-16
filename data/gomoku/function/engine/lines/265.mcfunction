execute unless score #b265 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:264,s1:263,s2:262,s3:261,s4:260,s5:259,s6:258,s7:257,s8:256,s9:255,s10:254,s11:253,s12:252,s13:251,s14:250,s15:249,s16:248,s17:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[265]} run data modify entity @s data.gomoku.win append value 265
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:264,s1:263,s2:262,s3:261,s4:260,s5:259,s6:258,s7:257,s8:256,s9:255,s10:254,s11:253,s12:252,s13:251,s14:250,s15:249,s16:248,s17:247}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:246,s1:227,s2:208,s3:189,s4:170,s5:151,s6:132,s7:113,s8:94,s9:75,s10:56,s11:37,s12:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:284,s1:303,s2:322,s3:341,s4:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[265]} run data modify entity @s data.gomoku.win append value 265
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:246,s1:227,s2:208,s3:189,s4:170,s5:151,s6:132,s7:113,s8:94,s9:75,s10:56,s11:37,s12:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:284,s1:303,s2:322,s3:341,s4:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:245,s1:225,s2:205,s3:185,s4:165,s5:145,s6:125,s7:105,s8:85,s9:65,s10:45,s11:25,s12:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[265]} run data modify entity @s data.gomoku.win append value 265
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:245,s1:225,s2:205,s3:185,s4:165,s5:145,s6:125,s7:105,s8:85,s9:65,s10:45,s11:25,s12:5}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:283,s1:301,s2:319,s3:337,s4:355}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[265]} run data modify entity @s data.gomoku.win append value 265
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:283,s1:301,s2:319,s3:337,s4:355}
