execute unless score #b42 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:41,s1:40,s2:39,s3:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:43,s1:44,s2:45,s3:46,s4:47,s5:48,s6:49,s7:50,s8:51,s9:52,s10:53,s11:54,s12:55,s13:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[42]} run data modify entity @s data.gomoku.win append value 42
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:41,s1:40,s2:39,s3:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:43,s1:44,s2:45,s3:46,s4:47,s5:48,s6:49,s7:50,s8:51,s9:52,s10:53,s11:54,s12:55,s13:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:23,s1:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:61,s1:80,s2:99,s3:118,s4:137,s5:156,s6:175,s7:194,s8:213,s9:232,s10:251,s11:270,s12:289,s13:308,s14:327,s15:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[42]} run data modify entity @s data.gomoku.win append value 42
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:23,s1:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:61,s1:80,s2:99,s3:118,s4:137,s5:156,s6:175,s7:194,s8:213,s9:232,s10:251,s11:270,s12:289,s13:308,s14:327,s15:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:22,s1:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:62,s1:82,s2:102,s3:122,s4:142,s5:162,s6:182,s7:202,s8:222,s9:242,s10:262,s11:282,s12:302,s13:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[42]} run data modify entity @s data.gomoku.win append value 42
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:22,s1:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:62,s1:82,s2:102,s3:122,s4:142,s5:162,s6:182,s7:202,s8:222,s9:242,s10:262,s11:282,s12:302,s13:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:60,s1:78,s2:96,s3:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:24,s1:6}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[42]} run data modify entity @s data.gomoku.win append value 42
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:60,s1:78,s2:96,s3:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:24,s1:6}
