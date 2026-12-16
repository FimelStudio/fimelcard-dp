execute unless score #b343 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:344,s1:345,s2:346,s3:347,s4:348,s5:349,s6:350,s7:351,s8:352,s9:353,s10:354,s11:355,s12:356,s13:357,s14:358,s15:359,s16:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[343]} run data modify entity @s data.gomoku.win append value 343
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:344,s1:345,s2:346,s3:347,s4:348,s5:349,s6:350,s7:351,s8:352,s9:353,s10:354,s11:355,s12:356,s13:357,s14:358,s15:359,s16:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:324,s1:305,s2:286,s3:267,s4:248,s5:229,s6:210,s7:191,s8:172,s9:153,s10:134,s11:115,s12:96,s13:77,s14:58,s15:39,s16:20,s17:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[343]} run data modify entity @s data.gomoku.win append value 343
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:324,s1:305,s2:286,s3:267,s4:248,s5:229,s6:210,s7:191,s8:172,s9:153,s10:134,s11:115,s12:96,s13:77,s14:58,s15:39,s16:20,s17:1}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[343]} run data modify entity @s data.gomoku.win append value 343
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:323}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:325,s1:307,s2:289,s3:271,s4:253,s5:235,s6:217,s7:199,s8:181,s9:163,s10:145,s11:127,s12:109,s13:91,s14:73,s15:55,s16:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[343]} run data modify entity @s data.gomoku.win append value 343
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:325,s1:307,s2:289,s3:271,s4:253,s5:235,s6:217,s7:199,s8:181,s9:163,s10:145,s11:127,s12:109,s13:91,s14:73,s15:55,s16:37}
