execute unless score #b355 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:354,s1:353,s2:352,s3:351,s4:350,s5:349,s6:348,s7:347,s8:346,s9:345,s10:344,s11:343,s12:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:356,s1:357,s2:358,s3:359,s4:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[355]} run data modify entity @s data.gomoku.win append value 355
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:354,s1:353,s2:352,s3:351,s4:350,s5:349,s6:348,s7:347,s8:346,s9:345,s10:344,s11:343,s12:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:356,s1:357,s2:358,s3:359,s4:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:336,s1:317,s2:298,s3:279,s4:260,s5:241,s6:222,s7:203,s8:184,s9:165,s10:146,s11:127,s12:108,s13:89,s14:70,s15:51,s16:32,s17:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[355]} run data modify entity @s data.gomoku.win append value 355
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:336,s1:317,s2:298,s3:279,s4:260,s5:241,s6:222,s7:203,s8:184,s9:165,s10:146,s11:127,s12:108,s13:89,s14:70,s15:51,s16:32,s17:13}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:335,s1:315,s2:295,s3:275,s4:255,s5:235,s6:215,s7:195,s8:175,s9:155,s10:135,s11:115,s12:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[355]} run data modify entity @s data.gomoku.win append value 355
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:335,s1:315,s2:295,s3:275,s4:255,s5:235,s6:215,s7:195,s8:175,s9:155,s10:135,s11:115,s12:95}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:337,s1:319,s2:301,s3:283,s4:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[355]} run data modify entity @s data.gomoku.win append value 355
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:337,s1:319,s2:301,s3:283,s4:265}
