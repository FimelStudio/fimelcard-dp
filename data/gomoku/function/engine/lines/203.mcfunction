execute unless score #b203 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:202,s1:201,s2:200,s3:199,s4:198,s5:197,s6:196,s7:195,s8:194,s9:193,s10:192,s11:191,s12:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:204,s1:205,s2:206,s3:207,s4:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[203]} run data modify entity @s data.gomoku.win append value 203
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:202,s1:201,s2:200,s3:199,s4:198,s5:197,s6:196,s7:195,s8:194,s9:193,s10:192,s11:191,s12:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:204,s1:205,s2:206,s3:207,s4:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:184,s1:165,s2:146,s3:127,s4:108,s5:89,s6:70,s7:51,s8:32,s9:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:222,s1:241,s2:260,s3:279,s4:298,s5:317,s6:336,s7:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[203]} run data modify entity @s data.gomoku.win append value 203
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:184,s1:165,s2:146,s3:127,s4:108,s5:89,s6:70,s7:51,s8:32,s9:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:222,s1:241,s2:260,s3:279,s4:298,s5:317,s6:336,s7:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:183,s1:163,s2:143,s3:123,s4:103,s5:83,s6:63,s7:43,s8:23,s9:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:223,s1:243,s2:263,s3:283,s4:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[203]} run data modify entity @s data.gomoku.win append value 203
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:183,s1:163,s2:143,s3:123,s4:103,s5:83,s6:63,s7:43,s8:23,s9:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:223,s1:243,s2:263,s3:283,s4:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:221,s1:239,s2:257,s3:275,s4:293,s5:311,s6:329,s7:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:185,s1:167,s2:149,s3:131,s4:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[203]} run data modify entity @s data.gomoku.win append value 203
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:221,s1:239,s2:257,s3:275,s4:293,s5:311,s6:329,s7:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:185,s1:167,s2:149,s3:131,s4:113}
