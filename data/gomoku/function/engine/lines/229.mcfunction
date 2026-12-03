execute unless score #b229 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:230,s1:231,s2:232,s3:233,s4:234,s5:235,s6:236,s7:237,s8:238,s9:239,s10:240,s11:241,s12:242,s13:243,s14:244,s15:245,s16:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[229]} run data modify entity @s data.gomoku.win append value 229
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:230,s1:231,s2:232,s3:233,s4:234,s5:235,s6:236,s7:237,s8:238,s9:239,s10:240,s11:241,s12:242,s13:243,s14:244,s15:245,s16:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:210,s1:191,s2:172,s3:153,s4:134,s5:115,s6:96,s7:77,s8:58,s9:39,s10:20,s11:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:248,s1:267,s2:286,s3:305,s4:324,s5:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[229]} run data modify entity @s data.gomoku.win append value 229
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:210,s1:191,s2:172,s3:153,s4:134,s5:115,s6:96,s7:77,s8:58,s9:39,s10:20,s11:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:248,s1:267,s2:286,s3:305,s4:324,s5:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:249,s1:269,s2:289,s3:309,s4:329,s5:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[229]} run data modify entity @s data.gomoku.win append value 229
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:249,s1:269,s2:289,s3:309,s4:329,s5:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:211,s1:193,s2:175,s3:157,s4:139,s5:121,s6:103,s7:85,s8:67,s9:49,s10:31,s11:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[229]} run data modify entity @s data.gomoku.win append value 229
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:211,s1:193,s2:175,s3:157,s4:139,s5:121,s6:103,s7:85,s8:67,s9:49,s10:31,s11:13}
