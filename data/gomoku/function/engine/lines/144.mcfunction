execute unless score #b144 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:143,s1:142,s2:141,s3:140,s4:139,s5:138,s6:137,s7:136,s8:135,s9:134,s10:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:145,s1:146,s2:147,s3:148,s4:149,s5:150,s6:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[144]} run data modify entity @s data.gomoku.win append value 144
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:143,s1:142,s2:141,s3:140,s4:139,s5:138,s6:137,s7:136,s8:135,s9:134,s10:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:145,s1:146,s2:147,s3:148,s4:149,s5:150,s6:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:125,s1:106,s2:87,s3:68,s4:49,s5:30,s6:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:163,s1:182,s2:201,s3:220,s4:239,s5:258,s6:277,s7:296,s8:315,s9:334,s10:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[144]} run data modify entity @s data.gomoku.win append value 144
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:125,s1:106,s2:87,s3:68,s4:49,s5:30,s6:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:163,s1:182,s2:201,s3:220,s4:239,s5:258,s6:277,s7:296,s8:315,s9:334,s10:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:124,s1:104,s2:84,s3:64,s4:44,s5:24,s6:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:164,s1:184,s2:204,s3:224,s4:244,s5:264,s6:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[144]} run data modify entity @s data.gomoku.win append value 144
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:124,s1:104,s2:84,s3:64,s4:44,s5:24,s6:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:164,s1:184,s2:204,s3:224,s4:244,s5:264,s6:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:162,s1:180,s2:198,s3:216,s4:234,s5:252,s6:270,s7:288,s8:306,s9:324,s10:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:126,s1:108,s2:90,s3:72,s4:54,s5:36,s6:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[144]} run data modify entity @s data.gomoku.win append value 144
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:162,s1:180,s2:198,s3:216,s4:234,s5:252,s6:270,s7:288,s8:306,s9:324,s10:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:126,s1:108,s2:90,s3:72,s4:54,s5:36,s6:18}
