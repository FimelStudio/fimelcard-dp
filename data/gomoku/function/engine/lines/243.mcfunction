execute unless score #b243 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:242,s1:241,s2:240,s3:239,s4:238,s5:237,s6:236,s7:235,s8:234,s9:233,s10:232,s11:231,s12:230,s13:229,s14:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:244,s1:245,s2:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[243]} run data modify entity @s data.gomoku.win append value 243
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:242,s1:241,s2:240,s3:239,s4:238,s5:237,s6:236,s7:235,s8:234,s9:233,s10:232,s11:231,s12:230,s13:229,s14:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:244,s1:245,s2:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:224,s1:205,s2:186,s3:167,s4:148,s5:129,s6:110,s7:91,s8:72,s9:53,s10:34,s11:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:262,s1:281,s2:300,s3:319,s4:338,s5:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[243]} run data modify entity @s data.gomoku.win append value 243
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:224,s1:205,s2:186,s3:167,s4:148,s5:129,s6:110,s7:91,s8:72,s9:53,s10:34,s11:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:262,s1:281,s2:300,s3:319,s4:338,s5:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:223,s1:203,s2:183,s3:163,s4:143,s5:123,s6:103,s7:83,s8:63,s9:43,s10:23,s11:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:263,s1:283,s2:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[243]} run data modify entity @s data.gomoku.win append value 243
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:223,s1:203,s2:183,s3:163,s4:143,s5:123,s6:103,s7:83,s8:63,s9:43,s10:23,s11:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:263,s1:283,s2:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:261,s1:279,s2:297,s3:315,s4:333,s5:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:225,s1:207,s2:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[243]} run data modify entity @s data.gomoku.win append value 243
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:261,s1:279,s2:297,s3:315,s4:333,s5:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:225,s1:207,s2:189}
