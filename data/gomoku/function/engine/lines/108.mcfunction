execute unless score #b108 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:107,s1:106,s2:105,s3:104,s4:103,s5:102,s6:101,s7:100,s8:99,s9:98,s10:97,s11:96,s12:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:109,s1:110,s2:111,s3:112,s4:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[108]} run data modify entity @s data.gomoku.win append value 108
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:107,s1:106,s2:105,s3:104,s4:103,s5:102,s6:101,s7:100,s8:99,s9:98,s10:97,s11:96,s12:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:109,s1:110,s2:111,s3:112,s4:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:89,s1:70,s2:51,s3:32,s4:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:127,s1:146,s2:165,s3:184,s4:203,s5:222,s6:241,s7:260,s8:279,s9:298,s10:317,s11:336,s12:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[108]} run data modify entity @s data.gomoku.win append value 108
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:89,s1:70,s2:51,s3:32,s4:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:127,s1:146,s2:165,s3:184,s4:203,s5:222,s6:241,s7:260,s8:279,s9:298,s10:317,s11:336,s12:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:88,s1:68,s2:48,s3:28,s4:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:128,s1:148,s2:168,s3:188,s4:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[108]} run data modify entity @s data.gomoku.win append value 108
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:88,s1:68,s2:48,s3:28,s4:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:128,s1:148,s2:168,s3:188,s4:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:126,s1:144,s2:162,s3:180,s4:198,s5:216,s6:234,s7:252,s8:270,s9:288,s10:306,s11:324,s12:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:90,s1:72,s2:54,s3:36,s4:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[108]} run data modify entity @s data.gomoku.win append value 108
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:126,s1:144,s2:162,s3:180,s4:198,s5:216,s6:234,s7:252,s8:270,s9:288,s10:306,s11:324,s12:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:90,s1:72,s2:54,s3:36,s4:18}
