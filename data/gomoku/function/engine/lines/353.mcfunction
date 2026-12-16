execute unless score #b353 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:352,s1:351,s2:350,s3:349,s4:348,s5:347,s6:346,s7:345,s8:344,s9:343,s10:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:354,s1:355,s2:356,s3:357,s4:358,s5:359,s6:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[353]} run data modify entity @s data.gomoku.win append value 353
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:352,s1:351,s2:350,s3:349,s4:348,s5:347,s6:346,s7:345,s8:344,s9:343,s10:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:354,s1:355,s2:356,s3:357,s4:358,s5:359,s6:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:334,s1:315,s2:296,s3:277,s4:258,s5:239,s6:220,s7:201,s8:182,s9:163,s10:144,s11:125,s12:106,s13:87,s14:68,s15:49,s16:30,s17:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[353]} run data modify entity @s data.gomoku.win append value 353
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:334,s1:315,s2:296,s3:277,s4:258,s5:239,s6:220,s7:201,s8:182,s9:163,s10:144,s11:125,s12:106,s13:87,s14:68,s15:49,s16:30,s17:11}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:333,s1:313,s2:293,s3:273,s4:253,s5:233,s6:213,s7:193,s8:173,s9:153,s10:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[353]} run data modify entity @s data.gomoku.win append value 353
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:333,s1:313,s2:293,s3:273,s4:253,s5:233,s6:213,s7:193,s8:173,s9:153,s10:133}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:335,s1:317,s2:299,s3:281,s4:263,s5:245,s6:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[353]} run data modify entity @s data.gomoku.win append value 353
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:335,s1:317,s2:299,s3:281,s4:263,s5:245,s6:227}
