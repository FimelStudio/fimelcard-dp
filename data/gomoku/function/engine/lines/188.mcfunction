execute unless score #b188 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:187,s1:186,s2:185,s3:184,s4:183,s5:182,s6:181,s7:180,s8:179,s9:178,s10:177,s11:176,s12:175,s13:174,s14:173,s15:172,s16:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[188]} run data modify entity @s data.gomoku.win append value 188
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:187,s1:186,s2:185,s3:184,s4:183,s5:182,s6:181,s7:180,s8:179,s9:178,s10:177,s11:176,s12:175,s13:174,s14:173,s15:172,s16:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:169,s1:150,s2:131,s3:112,s4:93,s5:74,s6:55,s7:36,s8:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:207,s1:226,s2:245,s3:264,s4:283,s5:302,s6:321,s7:340,s8:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[188]} run data modify entity @s data.gomoku.win append value 188
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:169,s1:150,s2:131,s3:112,s4:93,s5:74,s6:55,s7:36,s8:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:207,s1:226,s2:245,s3:264,s4:283,s5:302,s6:321,s7:340,s8:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:168,s1:148,s2:128,s3:108,s4:88,s5:68,s6:48,s7:28,s8:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[188]} run data modify entity @s data.gomoku.win append value 188
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:168,s1:148,s2:128,s3:108,s4:88,s5:68,s6:48,s7:28,s8:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:206,s1:224,s2:242,s3:260,s4:278,s5:296,s6:314,s7:332,s8:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[188]} run data modify entity @s data.gomoku.win append value 188
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:206,s1:224,s2:242,s3:260,s4:278,s5:296,s6:314,s7:332,s8:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:170}
