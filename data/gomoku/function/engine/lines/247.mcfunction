execute unless score #b247 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:248,s1:249,s2:250,s3:251,s4:252,s5:253,s6:254,s7:255,s8:256,s9:257,s10:258,s11:259,s12:260,s13:261,s14:262,s15:263,s16:264,s17:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[247]} run data modify entity @s data.gomoku.win append value 247
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:248,s1:249,s2:250,s3:251,s4:252,s5:253,s6:254,s7:255,s8:256,s9:257,s10:258,s11:259,s12:260,s13:261,s14:262,s15:263,s16:264,s17:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:228,s1:209,s2:190,s3:171,s4:152,s5:133,s6:114,s7:95,s8:76,s9:57,s10:38,s11:19,s12:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:266,s1:285,s2:304,s3:323,s4:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[247]} run data modify entity @s data.gomoku.win append value 247
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:228,s1:209,s2:190,s3:171,s4:152,s5:133,s6:114,s7:95,s8:76,s9:57,s10:38,s11:19,s12:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:266,s1:285,s2:304,s3:323,s4:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:267,s1:287,s2:307,s3:327,s4:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[247]} run data modify entity @s data.gomoku.win append value 247
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:267,s1:287,s2:307,s3:327,s4:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:229,s1:211,s2:193,s3:175,s4:157,s5:139,s6:121,s7:103,s8:85,s9:67,s10:49,s11:31,s12:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[247]} run data modify entity @s data.gomoku.win append value 247
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:229,s1:211,s2:193,s3:175,s4:157,s5:139,s6:121,s7:103,s8:85,s9:67,s10:49,s11:31,s12:13}
