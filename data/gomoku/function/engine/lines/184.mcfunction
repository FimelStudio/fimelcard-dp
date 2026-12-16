execute unless score #b184 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:183,s1:182,s2:181,s3:180,s4:179,s5:178,s6:177,s7:176,s8:175,s9:174,s10:173,s11:172,s12:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:185,s1:186,s2:187,s3:188,s4:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[184]} run data modify entity @s data.gomoku.win append value 184
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:183,s1:182,s2:181,s3:180,s4:179,s5:178,s6:177,s7:176,s8:175,s9:174,s10:173,s11:172,s12:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:185,s1:186,s2:187,s3:188,s4:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:165,s1:146,s2:127,s3:108,s4:89,s5:70,s6:51,s7:32,s8:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:203,s1:222,s2:241,s3:260,s4:279,s5:298,s6:317,s7:336,s8:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[184]} run data modify entity @s data.gomoku.win append value 184
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:165,s1:146,s2:127,s3:108,s4:89,s5:70,s6:51,s7:32,s8:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:203,s1:222,s2:241,s3:260,s4:279,s5:298,s6:317,s7:336,s8:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:164,s1:144,s2:124,s3:104,s4:84,s5:64,s6:44,s7:24,s8:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:204,s1:224,s2:244,s3:264,s4:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[184]} run data modify entity @s data.gomoku.win append value 184
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:164,s1:144,s2:124,s3:104,s4:84,s5:64,s6:44,s7:24,s8:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:204,s1:224,s2:244,s3:264,s4:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:202,s1:220,s2:238,s3:256,s4:274,s5:292,s6:310,s7:328,s8:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:166,s1:148,s2:130,s3:112,s4:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[184]} run data modify entity @s data.gomoku.win append value 184
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:202,s1:220,s2:238,s3:256,s4:274,s5:292,s6:310,s7:328,s8:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:166,s1:148,s2:130,s3:112,s4:94}
