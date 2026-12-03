execute unless score #b205 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:204,s1:203,s2:202,s3:201,s4:200,s5:199,s6:198,s7:197,s8:196,s9:195,s10:194,s11:193,s12:192,s13:191,s14:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:206,s1:207,s2:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[205]} run data modify entity @s data.gomoku.win append value 205
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:204,s1:203,s2:202,s3:201,s4:200,s5:199,s6:198,s7:197,s8:196,s9:195,s10:194,s11:193,s12:192,s13:191,s14:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:206,s1:207,s2:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:186,s1:167,s2:148,s3:129,s4:110,s5:91,s6:72,s7:53,s8:34,s9:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:224,s1:243,s2:262,s3:281,s4:300,s5:319,s6:338,s7:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[205]} run data modify entity @s data.gomoku.win append value 205
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:186,s1:167,s2:148,s3:129,s4:110,s5:91,s6:72,s7:53,s8:34,s9:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:224,s1:243,s2:262,s3:281,s4:300,s5:319,s6:338,s7:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:185,s1:165,s2:145,s3:125,s4:105,s5:85,s6:65,s7:45,s8:25,s9:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:225,s1:245,s2:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[205]} run data modify entity @s data.gomoku.win append value 205
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:185,s1:165,s2:145,s3:125,s4:105,s5:85,s6:65,s7:45,s8:25,s9:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:225,s1:245,s2:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:223,s1:241,s2:259,s3:277,s4:295,s5:313,s6:331,s7:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:187,s1:169,s2:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[205]} run data modify entity @s data.gomoku.win append value 205
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:223,s1:241,s2:259,s3:277,s4:295,s5:313,s6:331,s7:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:187,s1:169,s2:151}
