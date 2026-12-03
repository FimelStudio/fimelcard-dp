execute unless score #b295 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:294,s1:293,s2:292,s3:291,s4:290,s5:289,s6:288,s7:287,s8:286,s9:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:296,s1:297,s2:298,s3:299,s4:300,s5:301,s6:302,s7:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[295]} run data modify entity @s data.gomoku.win append value 295
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:294,s1:293,s2:292,s3:291,s4:290,s5:289,s6:288,s7:287,s8:286,s9:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:296,s1:297,s2:298,s3:299,s4:300,s5:301,s6:302,s7:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:276,s1:257,s2:238,s3:219,s4:200,s5:181,s6:162,s7:143,s8:124,s9:105,s10:86,s11:67,s12:48,s13:29,s14:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:314,s1:333,s2:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[295]} run data modify entity @s data.gomoku.win append value 295
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:276,s1:257,s2:238,s3:219,s4:200,s5:181,s6:162,s7:143,s8:124,s9:105,s10:86,s11:67,s12:48,s13:29,s14:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:314,s1:333,s2:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:275,s1:255,s2:235,s3:215,s4:195,s5:175,s6:155,s7:135,s8:115,s9:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:315,s1:335,s2:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[295]} run data modify entity @s data.gomoku.win append value 295
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:275,s1:255,s2:235,s3:215,s4:195,s5:175,s6:155,s7:135,s8:115,s9:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:315,s1:335,s2:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:313,s1:331,s2:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:277,s1:259,s2:241,s3:223,s4:205,s5:187,s6:169,s7:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[295]} run data modify entity @s data.gomoku.win append value 295
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:313,s1:331,s2:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:277,s1:259,s2:241,s3:223,s4:205,s5:187,s6:169,s7:151}
