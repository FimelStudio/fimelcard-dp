execute unless score #b277 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:276,s1:275,s2:274,s3:273,s4:272,s5:271,s6:270,s7:269,s8:268,s9:267,s10:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:278,s1:279,s2:280,s3:281,s4:282,s5:283,s6:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[277]} run data modify entity @s data.gomoku.win append value 277
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:276,s1:275,s2:274,s3:273,s4:272,s5:271,s6:270,s7:269,s8:268,s9:267,s10:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:278,s1:279,s2:280,s3:281,s4:282,s5:283,s6:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:258,s1:239,s2:220,s3:201,s4:182,s5:163,s6:144,s7:125,s8:106,s9:87,s10:68,s11:49,s12:30,s13:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:296,s1:315,s2:334,s3:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[277]} run data modify entity @s data.gomoku.win append value 277
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:258,s1:239,s2:220,s3:201,s4:182,s5:163,s6:144,s7:125,s8:106,s9:87,s10:68,s11:49,s12:30,s13:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:296,s1:315,s2:334,s3:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:257,s1:237,s2:217,s3:197,s4:177,s5:157,s6:137,s7:117,s8:97,s9:77,s10:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:297,s1:317,s2:337,s3:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[277]} run data modify entity @s data.gomoku.win append value 277
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:257,s1:237,s2:217,s3:197,s4:177,s5:157,s6:137,s7:117,s8:97,s9:77,s10:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:297,s1:317,s2:337,s3:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:295,s1:313,s2:331,s3:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:259,s1:241,s2:223,s3:205,s4:187,s5:169,s6:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[277]} run data modify entity @s data.gomoku.win append value 277
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:295,s1:313,s2:331,s3:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:259,s1:241,s2:223,s3:205,s4:187,s5:169,s6:151}
