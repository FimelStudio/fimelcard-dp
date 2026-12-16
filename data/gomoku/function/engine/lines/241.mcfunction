execute unless score #b241 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:240,s1:239,s2:238,s3:237,s4:236,s5:235,s6:234,s7:233,s8:232,s9:231,s10:230,s11:229,s12:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:242,s1:243,s2:244,s3:245,s4:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[241]} run data modify entity @s data.gomoku.win append value 241
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:240,s1:239,s2:238,s3:237,s4:236,s5:235,s6:234,s7:233,s8:232,s9:231,s10:230,s11:229,s12:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:242,s1:243,s2:244,s3:245,s4:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:222,s1:203,s2:184,s3:165,s4:146,s5:127,s6:108,s7:89,s8:70,s9:51,s10:32,s11:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:260,s1:279,s2:298,s3:317,s4:336,s5:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[241]} run data modify entity @s data.gomoku.win append value 241
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:222,s1:203,s2:184,s3:165,s4:146,s5:127,s6:108,s7:89,s8:70,s9:51,s10:32,s11:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:260,s1:279,s2:298,s3:317,s4:336,s5:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:221,s1:201,s2:181,s3:161,s4:141,s5:121,s6:101,s7:81,s8:61,s9:41,s10:21,s11:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:261,s1:281,s2:301,s3:321,s4:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[241]} run data modify entity @s data.gomoku.win append value 241
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:221,s1:201,s2:181,s3:161,s4:141,s5:121,s6:101,s7:81,s8:61,s9:41,s10:21,s11:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:261,s1:281,s2:301,s3:321,s4:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:259,s1:277,s2:295,s3:313,s4:331,s5:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:223,s1:205,s2:187,s3:169,s4:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[241]} run data modify entity @s data.gomoku.win append value 241
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:259,s1:277,s2:295,s3:313,s4:331,s5:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:223,s1:205,s2:187,s3:169,s4:151}
