execute unless score #b4 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:3,s1:2,s2:1,s3:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:5,s1:6,s2:7,s3:8,s4:9,s5:10,s6:11,s7:12,s8:13,s9:14,s10:15,s11:16,s12:17,s13:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[4]} run data modify entity @s data.gomoku.win append value 4
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:3,s1:2,s2:1,s3:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:5,s1:6,s2:7,s3:8,s4:9,s5:10,s6:11,s7:12,s8:13,s9:14,s10:15,s11:16,s12:17,s13:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:23,s1:42,s2:61,s3:80,s4:99,s5:118,s6:137,s7:156,s8:175,s9:194,s10:213,s11:232,s12:251,s13:270,s14:289,s15:308,s16:327,s17:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[4]} run data modify entity @s data.gomoku.win append value 4
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:23,s1:42,s2:61,s3:80,s4:99,s5:118,s6:137,s7:156,s8:175,s9:194,s10:213,s11:232,s12:251,s13:270,s14:289,s15:308,s16:327,s17:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:24,s1:44,s2:64,s3:84,s4:104,s5:124,s6:144,s7:164,s8:184,s9:204,s10:224,s11:244,s12:264,s13:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[4]} run data modify entity @s data.gomoku.win append value 4
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:24,s1:44,s2:64,s3:84,s4:104,s5:124,s6:144,s7:164,s8:184,s9:204,s10:224,s11:244,s12:264,s13:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:22,s1:40,s2:58,s3:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[4]} run data modify entity @s data.gomoku.win append value 4
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:22,s1:40,s2:58,s3:76}
