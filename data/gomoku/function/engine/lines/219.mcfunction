execute unless score #b219 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:218,s1:217,s2:216,s3:215,s4:214,s5:213,s6:212,s7:211,s8:210,s9:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:220,s1:221,s2:222,s3:223,s4:224,s5:225,s6:226,s7:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[219]} run data modify entity @s data.gomoku.win append value 219
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:218,s1:217,s2:216,s3:215,s4:214,s5:213,s6:212,s7:211,s8:210,s9:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:220,s1:221,s2:222,s3:223,s4:224,s5:225,s6:226,s7:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:200,s1:181,s2:162,s3:143,s4:124,s5:105,s6:86,s7:67,s8:48,s9:29,s10:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:238,s1:257,s2:276,s3:295,s4:314,s5:333,s6:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[219]} run data modify entity @s data.gomoku.win append value 219
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:200,s1:181,s2:162,s3:143,s4:124,s5:105,s6:86,s7:67,s8:48,s9:29,s10:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:238,s1:257,s2:276,s3:295,s4:314,s5:333,s6:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:199,s1:179,s2:159,s3:139,s4:119,s5:99,s6:79,s7:59,s8:39,s9:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:239,s1:259,s2:279,s3:299,s4:319,s5:339,s6:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[219]} run data modify entity @s data.gomoku.win append value 219
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:199,s1:179,s2:159,s3:139,s4:119,s5:99,s6:79,s7:59,s8:39,s9:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:239,s1:259,s2:279,s3:299,s4:319,s5:339,s6:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:237,s1:255,s2:273,s3:291,s4:309,s5:327,s6:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:201,s1:183,s2:165,s3:147,s4:129,s5:111,s6:93,s7:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[219]} run data modify entity @s data.gomoku.win append value 219
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:237,s1:255,s2:273,s3:291,s4:309,s5:327,s6:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:201,s1:183,s2:165,s3:147,s4:129,s5:111,s6:93,s7:75}
