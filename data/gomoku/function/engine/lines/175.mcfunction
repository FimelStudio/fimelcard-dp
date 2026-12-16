execute unless score #b175 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:174,s1:173,s2:172,s3:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:176,s1:177,s2:178,s3:179,s4:180,s5:181,s6:182,s7:183,s8:184,s9:185,s10:186,s11:187,s12:188,s13:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[175]} run data modify entity @s data.gomoku.win append value 175
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:174,s1:173,s2:172,s3:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:176,s1:177,s2:178,s3:179,s4:180,s5:181,s6:182,s7:183,s8:184,s9:185,s10:186,s11:187,s12:188,s13:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:156,s1:137,s2:118,s3:99,s4:80,s5:61,s6:42,s7:23,s8:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:194,s1:213,s2:232,s3:251,s4:270,s5:289,s6:308,s7:327,s8:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[175]} run data modify entity @s data.gomoku.win append value 175
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:156,s1:137,s2:118,s3:99,s4:80,s5:61,s6:42,s7:23,s8:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:194,s1:213,s2:232,s3:251,s4:270,s5:289,s6:308,s7:327,s8:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:155,s1:135,s2:115,s3:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:195,s1:215,s2:235,s3:255,s4:275,s5:295,s6:315,s7:335,s8:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[175]} run data modify entity @s data.gomoku.win append value 175
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:155,s1:135,s2:115,s3:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:195,s1:215,s2:235,s3:255,s4:275,s5:295,s6:315,s7:335,s8:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:193,s1:211,s2:229,s3:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:157,s1:139,s2:121,s3:103,s4:85,s5:67,s6:49,s7:31,s8:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[175]} run data modify entity @s data.gomoku.win append value 175
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:193,s1:211,s2:229,s3:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:157,s1:139,s2:121,s3:103,s4:85,s5:67,s6:49,s7:31,s8:13}
