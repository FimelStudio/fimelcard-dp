execute unless score #b209 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:210,s1:211,s2:212,s3:213,s4:214,s5:215,s6:216,s7:217,s8:218,s9:219,s10:220,s11:221,s12:222,s13:223,s14:224,s15:225,s16:226,s17:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[209]} run data modify entity @s data.gomoku.win append value 209
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:210,s1:211,s2:212,s3:213,s4:214,s5:215,s6:216,s7:217,s8:218,s9:219,s10:220,s11:221,s12:222,s13:223,s14:224,s15:225,s16:226,s17:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:190,s1:171,s2:152,s3:133,s4:114,s5:95,s6:76,s7:57,s8:38,s9:19,s10:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:228,s1:247,s2:266,s3:285,s4:304,s5:323,s6:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[209]} run data modify entity @s data.gomoku.win append value 209
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:190,s1:171,s2:152,s3:133,s4:114,s5:95,s6:76,s7:57,s8:38,s9:19,s10:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:228,s1:247,s2:266,s3:285,s4:304,s5:323,s6:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:229,s1:249,s2:269,s3:289,s4:309,s5:329,s6:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[209]} run data modify entity @s data.gomoku.win append value 209
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:229,s1:249,s2:269,s3:289,s4:309,s5:329,s6:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:191,s1:173,s2:155,s3:137,s4:119,s5:101,s6:83,s7:65,s8:47,s9:29,s10:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[209]} run data modify entity @s data.gomoku.win append value 209
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:191,s1:173,s2:155,s3:137,s4:119,s5:101,s6:83,s7:65,s8:47,s9:29,s10:11}
