execute unless score #b223 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:222,s1:221,s2:220,s3:219,s4:218,s5:217,s6:216,s7:215,s8:214,s9:213,s10:212,s11:211,s12:210,s13:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:224,s1:225,s2:226,s3:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[223]} run data modify entity @s data.gomoku.win append value 223
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:222,s1:221,s2:220,s3:219,s4:218,s5:217,s6:216,s7:215,s8:214,s9:213,s10:212,s11:211,s12:210,s13:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:224,s1:225,s2:226,s3:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:204,s1:185,s2:166,s3:147,s4:128,s5:109,s6:90,s7:71,s8:52,s9:33,s10:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:242,s1:261,s2:280,s3:299,s4:318,s5:337,s6:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[223]} run data modify entity @s data.gomoku.win append value 223
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:204,s1:185,s2:166,s3:147,s4:128,s5:109,s6:90,s7:71,s8:52,s9:33,s10:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:242,s1:261,s2:280,s3:299,s4:318,s5:337,s6:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:203,s1:183,s2:163,s3:143,s4:123,s5:103,s6:83,s7:63,s8:43,s9:23,s10:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:243,s1:263,s2:283,s3:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[223]} run data modify entity @s data.gomoku.win append value 223
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:203,s1:183,s2:163,s3:143,s4:123,s5:103,s6:83,s7:63,s8:43,s9:23,s10:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:243,s1:263,s2:283,s3:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:241,s1:259,s2:277,s3:295,s4:313,s5:331,s6:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:205,s1:187,s2:169,s3:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[223]} run data modify entity @s data.gomoku.win append value 223
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:241,s1:259,s2:277,s3:295,s4:313,s5:331,s6:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:205,s1:187,s2:169,s3:151}
