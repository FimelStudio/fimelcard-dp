execute unless score #b358 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:357,s1:356,s2:355,s3:354,s4:353,s5:352,s6:351,s7:350,s8:349,s9:348,s10:347,s11:346,s12:345,s13:344,s14:343,s15:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:359,s1:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[358]} run data modify entity @s data.gomoku.win append value 358
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:357,s1:356,s2:355,s3:354,s4:353,s5:352,s6:351,s7:350,s8:349,s9:348,s10:347,s11:346,s12:345,s13:344,s14:343,s15:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:359,s1:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:339,s1:320,s2:301,s3:282,s4:263,s5:244,s6:225,s7:206,s8:187,s9:168,s10:149,s11:130,s12:111,s13:92,s14:73,s15:54,s16:35,s17:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[358]} run data modify entity @s data.gomoku.win append value 358
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:339,s1:320,s2:301,s3:282,s4:263,s5:244,s6:225,s7:206,s8:187,s9:168,s10:149,s11:130,s12:111,s13:92,s14:73,s15:54,s16:35,s17:16}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:338,s1:318,s2:298,s3:278,s4:258,s5:238,s6:218,s7:198,s8:178,s9:158,s10:138,s11:118,s12:98,s13:78,s14:58,s15:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[358]} run data modify entity @s data.gomoku.win append value 358
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:338,s1:318,s2:298,s3:278,s4:258,s5:238,s6:218,s7:198,s8:178,s9:158,s10:138,s11:118,s12:98,s13:78,s14:58,s15:38}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:340,s1:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[358]} run data modify entity @s data.gomoku.win append value 358
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:340,s1:322}
