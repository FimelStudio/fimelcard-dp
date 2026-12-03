execute unless score #b204 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:203,s1:202,s2:201,s3:200,s4:199,s5:198,s6:197,s7:196,s8:195,s9:194,s10:193,s11:192,s12:191,s13:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:205,s1:206,s2:207,s3:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[204]} run data modify entity @s data.gomoku.win append value 204
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:203,s1:202,s2:201,s3:200,s4:199,s5:198,s6:197,s7:196,s8:195,s9:194,s10:193,s11:192,s12:191,s13:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:205,s1:206,s2:207,s3:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:185,s1:166,s2:147,s3:128,s4:109,s5:90,s6:71,s7:52,s8:33,s9:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:223,s1:242,s2:261,s3:280,s4:299,s5:318,s6:337,s7:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[204]} run data modify entity @s data.gomoku.win append value 204
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:185,s1:166,s2:147,s3:128,s4:109,s5:90,s6:71,s7:52,s8:33,s9:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:223,s1:242,s2:261,s3:280,s4:299,s5:318,s6:337,s7:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:184,s1:164,s2:144,s3:124,s4:104,s5:84,s6:64,s7:44,s8:24,s9:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:224,s1:244,s2:264,s3:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[204]} run data modify entity @s data.gomoku.win append value 204
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:184,s1:164,s2:144,s3:124,s4:104,s5:84,s6:64,s7:44,s8:24,s9:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:224,s1:244,s2:264,s3:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:222,s1:240,s2:258,s3:276,s4:294,s5:312,s6:330,s7:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:186,s1:168,s2:150,s3:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[204]} run data modify entity @s data.gomoku.win append value 204
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:222,s1:240,s2:258,s3:276,s4:294,s5:312,s6:330,s7:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:186,s1:168,s2:150,s3:132}
