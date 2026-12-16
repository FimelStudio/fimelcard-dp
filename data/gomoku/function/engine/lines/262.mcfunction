execute unless score #b262 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:261,s1:260,s2:259,s3:258,s4:257,s5:256,s6:255,s7:254,s8:253,s9:252,s10:251,s11:250,s12:249,s13:248,s14:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:263,s1:264,s2:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[262]} run data modify entity @s data.gomoku.win append value 262
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:261,s1:260,s2:259,s3:258,s4:257,s5:256,s6:255,s7:254,s8:253,s9:252,s10:251,s11:250,s12:249,s13:248,s14:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:263,s1:264,s2:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:243,s1:224,s2:205,s3:186,s4:167,s5:148,s6:129,s7:110,s8:91,s9:72,s10:53,s11:34,s12:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:281,s1:300,s2:319,s3:338,s4:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[262]} run data modify entity @s data.gomoku.win append value 262
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:243,s1:224,s2:205,s3:186,s4:167,s5:148,s6:129,s7:110,s8:91,s9:72,s10:53,s11:34,s12:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:281,s1:300,s2:319,s3:338,s4:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:242,s1:222,s2:202,s3:182,s4:162,s5:142,s6:122,s7:102,s8:82,s9:62,s10:42,s11:22,s12:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:282,s1:302,s2:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[262]} run data modify entity @s data.gomoku.win append value 262
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:242,s1:222,s2:202,s3:182,s4:162,s5:142,s6:122,s7:102,s8:82,s9:62,s10:42,s11:22,s12:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:282,s1:302,s2:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:280,s1:298,s2:316,s3:334,s4:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:244,s1:226,s2:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[262]} run data modify entity @s data.gomoku.win append value 262
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:280,s1:298,s2:316,s3:334,s4:352}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:244,s1:226,s2:208}
