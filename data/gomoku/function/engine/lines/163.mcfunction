execute unless score #b163 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:162,s1:161,s2:160,s3:159,s4:158,s5:157,s6:156,s7:155,s8:154,s9:153,s10:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:164,s1:165,s2:166,s3:167,s4:168,s5:169,s6:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[163]} run data modify entity @s data.gomoku.win append value 163
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:162,s1:161,s2:160,s3:159,s4:158,s5:157,s6:156,s7:155,s8:154,s9:153,s10:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:164,s1:165,s2:166,s3:167,s4:168,s5:169,s6:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:144,s1:125,s2:106,s3:87,s4:68,s5:49,s6:30,s7:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:182,s1:201,s2:220,s3:239,s4:258,s5:277,s6:296,s7:315,s8:334,s9:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[163]} run data modify entity @s data.gomoku.win append value 163
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:144,s1:125,s2:106,s3:87,s4:68,s5:49,s6:30,s7:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:182,s1:201,s2:220,s3:239,s4:258,s5:277,s6:296,s7:315,s8:334,s9:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:143,s1:123,s2:103,s3:83,s4:63,s5:43,s6:23,s7:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:183,s1:203,s2:223,s3:243,s4:263,s5:283,s6:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[163]} run data modify entity @s data.gomoku.win append value 163
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:143,s1:123,s2:103,s3:83,s4:63,s5:43,s6:23,s7:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:183,s1:203,s2:223,s3:243,s4:263,s5:283,s6:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:181,s1:199,s2:217,s3:235,s4:253,s5:271,s6:289,s7:307,s8:325,s9:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:145,s1:127,s2:109,s3:91,s4:73,s5:55,s6:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[163]} run data modify entity @s data.gomoku.win append value 163
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:181,s1:199,s2:217,s3:235,s4:253,s5:271,s6:289,s7:307,s8:325,s9:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:145,s1:127,s2:109,s3:91,s4:73,s5:55,s6:37}
