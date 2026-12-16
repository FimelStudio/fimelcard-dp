execute unless score #b176 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:175,s1:174,s2:173,s3:172,s4:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:177,s1:178,s2:179,s3:180,s4:181,s5:182,s6:183,s7:184,s8:185,s9:186,s10:187,s11:188,s12:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[176]} run data modify entity @s data.gomoku.win append value 176
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:175,s1:174,s2:173,s3:172,s4:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:177,s1:178,s2:179,s3:180,s4:181,s5:182,s6:183,s7:184,s8:185,s9:186,s10:187,s11:188,s12:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:157,s1:138,s2:119,s3:100,s4:81,s5:62,s6:43,s7:24,s8:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:195,s1:214,s2:233,s3:252,s4:271,s5:290,s6:309,s7:328,s8:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[176]} run data modify entity @s data.gomoku.win append value 176
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:157,s1:138,s2:119,s3:100,s4:81,s5:62,s6:43,s7:24,s8:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:195,s1:214,s2:233,s3:252,s4:271,s5:290,s6:309,s7:328,s8:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:156,s1:136,s2:116,s3:96,s4:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:196,s1:216,s2:236,s3:256,s4:276,s5:296,s6:316,s7:336,s8:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[176]} run data modify entity @s data.gomoku.win append value 176
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:156,s1:136,s2:116,s3:96,s4:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:196,s1:216,s2:236,s3:256,s4:276,s5:296,s6:316,s7:336,s8:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:194,s1:212,s2:230,s3:248,s4:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:158,s1:140,s2:122,s3:104,s4:86,s5:68,s6:50,s7:32,s8:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[176]} run data modify entity @s data.gomoku.win append value 176
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:194,s1:212,s2:230,s3:248,s4:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:158,s1:140,s2:122,s3:104,s4:86,s5:68,s6:50,s7:32,s8:14}
