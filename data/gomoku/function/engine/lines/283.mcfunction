execute unless score #b283 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:282,s1:281,s2:280,s3:279,s4:278,s5:277,s6:276,s7:275,s8:274,s9:273,s10:272,s11:271,s12:270,s13:269,s14:268,s15:267,s16:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[283]} run data modify entity @s data.gomoku.win append value 283
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:282,s1:281,s2:280,s3:279,s4:278,s5:277,s6:276,s7:275,s8:274,s9:273,s10:272,s11:271,s12:270,s13:269,s14:268,s15:267,s16:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:264,s1:245,s2:226,s3:207,s4:188,s5:169,s6:150,s7:131,s8:112,s9:93,s10:74,s11:55,s12:36,s13:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:302,s1:321,s2:340,s3:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[283]} run data modify entity @s data.gomoku.win append value 283
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:264,s1:245,s2:226,s3:207,s4:188,s5:169,s6:150,s7:131,s8:112,s9:93,s10:74,s11:55,s12:36,s13:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:302,s1:321,s2:340,s3:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:263,s1:243,s2:223,s3:203,s4:183,s5:163,s6:143,s7:123,s8:103,s9:83,s10:63,s11:43,s12:23,s13:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[283]} run data modify entity @s data.gomoku.win append value 283
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:263,s1:243,s2:223,s3:203,s4:183,s5:163,s6:143,s7:123,s8:103,s9:83,s10:63,s11:43,s12:23,s13:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:301,s1:319,s2:337,s3:355}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[283]} run data modify entity @s data.gomoku.win append value 283
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:301,s1:319,s2:337,s3:355}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:265}
