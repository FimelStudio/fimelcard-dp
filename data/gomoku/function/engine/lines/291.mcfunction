execute unless score #b291 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:290,s1:289,s2:288,s3:287,s4:286,s5:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:292,s1:293,s2:294,s3:295,s4:296,s5:297,s6:298,s7:299,s8:300,s9:301,s10:302,s11:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[291]} run data modify entity @s data.gomoku.win append value 291
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:290,s1:289,s2:288,s3:287,s4:286,s5:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:292,s1:293,s2:294,s3:295,s4:296,s5:297,s6:298,s7:299,s8:300,s9:301,s10:302,s11:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:272,s1:253,s2:234,s3:215,s4:196,s5:177,s6:158,s7:139,s8:120,s9:101,s10:82,s11:63,s12:44,s13:25,s14:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:310,s1:329,s2:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[291]} run data modify entity @s data.gomoku.win append value 291
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:272,s1:253,s2:234,s3:215,s4:196,s5:177,s6:158,s7:139,s8:120,s9:101,s10:82,s11:63,s12:44,s13:25,s14:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:310,s1:329,s2:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:271,s1:251,s2:231,s3:211,s4:191,s5:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:311,s1:331,s2:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[291]} run data modify entity @s data.gomoku.win append value 291
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:271,s1:251,s2:231,s3:211,s4:191,s5:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:311,s1:331,s2:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:309,s1:327,s2:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:273,s1:255,s2:237,s3:219,s4:201,s5:183,s6:165,s7:147,s8:129,s9:111,s10:93,s11:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[291]} run data modify entity @s data.gomoku.win append value 291
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:309,s1:327,s2:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:273,s1:255,s2:237,s3:219,s4:201,s5:183,s6:165,s7:147,s8:129,s9:111,s10:93,s11:75}
