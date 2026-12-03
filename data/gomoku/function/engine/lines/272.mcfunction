execute unless score #b272 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:271,s1:270,s2:269,s3:268,s4:267,s5:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:273,s1:274,s2:275,s3:276,s4:277,s5:278,s6:279,s7:280,s8:281,s9:282,s10:283,s11:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[272]} run data modify entity @s data.gomoku.win append value 272
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:271,s1:270,s2:269,s3:268,s4:267,s5:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:273,s1:274,s2:275,s3:276,s4:277,s5:278,s6:279,s7:280,s8:281,s9:282,s10:283,s11:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:253,s1:234,s2:215,s3:196,s4:177,s5:158,s6:139,s7:120,s8:101,s9:82,s10:63,s11:44,s12:25,s13:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:291,s1:310,s2:329,s3:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[272]} run data modify entity @s data.gomoku.win append value 272
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:253,s1:234,s2:215,s3:196,s4:177,s5:158,s6:139,s7:120,s8:101,s9:82,s10:63,s11:44,s12:25,s13:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:291,s1:310,s2:329,s3:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:252,s1:232,s2:212,s3:192,s4:172,s5:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:292,s1:312,s2:332,s3:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[272]} run data modify entity @s data.gomoku.win append value 272
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:252,s1:232,s2:212,s3:192,s4:172,s5:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:292,s1:312,s2:332,s3:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:290,s1:308,s2:326,s3:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:254,s1:236,s2:218,s3:200,s4:182,s5:164,s6:146,s7:128,s8:110,s9:92,s10:74,s11:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[272]} run data modify entity @s data.gomoku.win append value 272
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:290,s1:308,s2:326,s3:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:254,s1:236,s2:218,s3:200,s4:182,s5:164,s6:146,s7:128,s8:110,s9:92,s10:74,s11:56}
