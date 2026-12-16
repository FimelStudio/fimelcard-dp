execute unless score #b211 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:210,s1:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:212,s1:213,s2:214,s3:215,s4:216,s5:217,s6:218,s7:219,s8:220,s9:221,s10:222,s11:223,s12:224,s13:225,s14:226,s15:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[211]} run data modify entity @s data.gomoku.win append value 211
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:210,s1:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:212,s1:213,s2:214,s3:215,s4:216,s5:217,s6:218,s7:219,s8:220,s9:221,s10:222,s11:223,s12:224,s13:225,s14:226,s15:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:192,s1:173,s2:154,s3:135,s4:116,s5:97,s6:78,s7:59,s8:40,s9:21,s10:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:230,s1:249,s2:268,s3:287,s4:306,s5:325,s6:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[211]} run data modify entity @s data.gomoku.win append value 211
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:192,s1:173,s2:154,s3:135,s4:116,s5:97,s6:78,s7:59,s8:40,s9:21,s10:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:230,s1:249,s2:268,s3:287,s4:306,s5:325,s6:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:191,s1:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:231,s1:251,s2:271,s3:291,s4:311,s5:331,s6:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[211]} run data modify entity @s data.gomoku.win append value 211
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:191,s1:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:231,s1:251,s2:271,s3:291,s4:311,s5:331,s6:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:229,s1:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:193,s1:175,s2:157,s3:139,s4:121,s5:103,s6:85,s7:67,s8:49,s9:31,s10:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[211]} run data modify entity @s data.gomoku.win append value 211
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:229,s1:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:193,s1:175,s2:157,s3:139,s4:121,s5:103,s6:85,s7:67,s8:49,s9:31,s10:13}
