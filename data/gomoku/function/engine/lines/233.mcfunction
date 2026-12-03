execute unless score #b233 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:232,s1:231,s2:230,s3:229,s4:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:234,s1:235,s2:236,s3:237,s4:238,s5:239,s6:240,s7:241,s8:242,s9:243,s10:244,s11:245,s12:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[233]} run data modify entity @s data.gomoku.win append value 233
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:232,s1:231,s2:230,s3:229,s4:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:234,s1:235,s2:236,s3:237,s4:238,s5:239,s6:240,s7:241,s8:242,s9:243,s10:244,s11:245,s12:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:214,s1:195,s2:176,s3:157,s4:138,s5:119,s6:100,s7:81,s8:62,s9:43,s10:24,s11:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:252,s1:271,s2:290,s3:309,s4:328,s5:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[233]} run data modify entity @s data.gomoku.win append value 233
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:214,s1:195,s2:176,s3:157,s4:138,s5:119,s6:100,s7:81,s8:62,s9:43,s10:24,s11:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:252,s1:271,s2:290,s3:309,s4:328,s5:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:213,s1:193,s2:173,s3:153,s4:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:253,s1:273,s2:293,s3:313,s4:333,s5:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[233]} run data modify entity @s data.gomoku.win append value 233
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:213,s1:193,s2:173,s3:153,s4:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:253,s1:273,s2:293,s3:313,s4:333,s5:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:251,s1:269,s2:287,s3:305,s4:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:215,s1:197,s2:179,s3:161,s4:143,s5:125,s6:107,s7:89,s8:71,s9:53,s10:35,s11:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[233]} run data modify entity @s data.gomoku.win append value 233
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:251,s1:269,s2:287,s3:305,s4:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:215,s1:197,s2:179,s3:161,s4:143,s5:125,s6:107,s7:89,s8:71,s9:53,s10:35,s11:17}
