execute unless score #b279 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:278,s1:277,s2:276,s3:275,s4:274,s5:273,s6:272,s7:271,s8:270,s9:269,s10:268,s11:267,s12:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:280,s1:281,s2:282,s3:283,s4:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[279]} run data modify entity @s data.gomoku.win append value 279
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:278,s1:277,s2:276,s3:275,s4:274,s5:273,s6:272,s7:271,s8:270,s9:269,s10:268,s11:267,s12:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:280,s1:281,s2:282,s3:283,s4:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:260,s1:241,s2:222,s3:203,s4:184,s5:165,s6:146,s7:127,s8:108,s9:89,s10:70,s11:51,s12:32,s13:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:298,s1:317,s2:336,s3:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[279]} run data modify entity @s data.gomoku.win append value 279
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:260,s1:241,s2:222,s3:203,s4:184,s5:165,s6:146,s7:127,s8:108,s9:89,s10:70,s11:51,s12:32,s13:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:298,s1:317,s2:336,s3:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:259,s1:239,s2:219,s3:199,s4:179,s5:159,s6:139,s7:119,s8:99,s9:79,s10:59,s11:39,s12:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:299,s1:319,s2:339,s3:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[279]} run data modify entity @s data.gomoku.win append value 279
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:259,s1:239,s2:219,s3:199,s4:179,s5:159,s6:139,s7:119,s8:99,s9:79,s10:59,s11:39,s12:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:299,s1:319,s2:339,s3:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:297,s1:315,s2:333,s3:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:261,s1:243,s2:225,s3:207,s4:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[279]} run data modify entity @s data.gomoku.win append value 279
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:297,s1:315,s2:333,s3:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:261,s1:243,s2:225,s3:207,s4:189}
