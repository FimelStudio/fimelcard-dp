execute unless score #b179 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:178,s1:177,s2:176,s3:175,s4:174,s5:173,s6:172,s7:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:180,s1:181,s2:182,s3:183,s4:184,s5:185,s6:186,s7:187,s8:188,s9:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[179]} run data modify entity @s data.gomoku.win append value 179
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:178,s1:177,s2:176,s3:175,s4:174,s5:173,s6:172,s7:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:180,s1:181,s2:182,s3:183,s4:184,s5:185,s6:186,s7:187,s8:188,s9:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:160,s1:141,s2:122,s3:103,s4:84,s5:65,s6:46,s7:27,s8:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:198,s1:217,s2:236,s3:255,s4:274,s5:293,s6:312,s7:331,s8:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[179]} run data modify entity @s data.gomoku.win append value 179
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:160,s1:141,s2:122,s3:103,s4:84,s5:65,s6:46,s7:27,s8:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:198,s1:217,s2:236,s3:255,s4:274,s5:293,s6:312,s7:331,s8:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:159,s1:139,s2:119,s3:99,s4:79,s5:59,s6:39,s7:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:199,s1:219,s2:239,s3:259,s4:279,s5:299,s6:319,s7:339,s8:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[179]} run data modify entity @s data.gomoku.win append value 179
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:159,s1:139,s2:119,s3:99,s4:79,s5:59,s6:39,s7:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:199,s1:219,s2:239,s3:259,s4:279,s5:299,s6:319,s7:339,s8:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:197,s1:215,s2:233,s3:251,s4:269,s5:287,s6:305,s7:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:161,s1:143,s2:125,s3:107,s4:89,s5:71,s6:53,s7:35,s8:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[179]} run data modify entity @s data.gomoku.win append value 179
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:197,s1:215,s2:233,s3:251,s4:269,s5:287,s6:305,s7:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:161,s1:143,s2:125,s3:107,s4:89,s5:71,s6:53,s7:35,s8:17}
