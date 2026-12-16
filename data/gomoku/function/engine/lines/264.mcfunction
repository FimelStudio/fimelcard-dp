execute unless score #b264 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:263,s1:262,s2:261,s3:260,s4:259,s5:258,s6:257,s7:256,s8:255,s9:254,s10:253,s11:252,s12:251,s13:250,s14:249,s15:248,s16:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[264]} run data modify entity @s data.gomoku.win append value 264
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:263,s1:262,s2:261,s3:260,s4:259,s5:258,s6:257,s7:256,s8:255,s9:254,s10:253,s11:252,s12:251,s13:250,s14:249,s15:248,s16:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:245,s1:226,s2:207,s3:188,s4:169,s5:150,s6:131,s7:112,s8:93,s9:74,s10:55,s11:36,s12:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:283,s1:302,s2:321,s3:340,s4:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[264]} run data modify entity @s data.gomoku.win append value 264
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:245,s1:226,s2:207,s3:188,s4:169,s5:150,s6:131,s7:112,s8:93,s9:74,s10:55,s11:36,s12:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:283,s1:302,s2:321,s3:340,s4:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:244,s1:224,s2:204,s3:184,s4:164,s5:144,s6:124,s7:104,s8:84,s9:64,s10:44,s11:24,s12:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[264]} run data modify entity @s data.gomoku.win append value 264
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:244,s1:224,s2:204,s3:184,s4:164,s5:144,s6:124,s7:104,s8:84,s9:64,s10:44,s11:24,s12:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:282,s1:300,s2:318,s3:336,s4:354}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[264]} run data modify entity @s data.gomoku.win append value 264
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:282,s1:300,s2:318,s3:336,s4:354}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:246}
