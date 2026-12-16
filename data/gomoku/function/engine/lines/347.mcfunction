execute unless score #b347 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:346,s1:345,s2:344,s3:343,s4:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:348,s1:349,s2:350,s3:351,s4:352,s5:353,s6:354,s7:355,s8:356,s9:357,s10:358,s11:359,s12:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[347]} run data modify entity @s data.gomoku.win append value 347
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:346,s1:345,s2:344,s3:343,s4:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:348,s1:349,s2:350,s3:351,s4:352,s5:353,s6:354,s7:355,s8:356,s9:357,s10:358,s11:359,s12:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:328,s1:309,s2:290,s3:271,s4:252,s5:233,s6:214,s7:195,s8:176,s9:157,s10:138,s11:119,s12:100,s13:81,s14:62,s15:43,s16:24,s17:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[347]} run data modify entity @s data.gomoku.win append value 347
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:328,s1:309,s2:290,s3:271,s4:252,s5:233,s6:214,s7:195,s8:176,s9:157,s10:138,s11:119,s12:100,s13:81,s14:62,s15:43,s16:24,s17:5}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:327,s1:307,s2:287,s3:267,s4:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[347]} run data modify entity @s data.gomoku.win append value 347
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:327,s1:307,s2:287,s3:267,s4:247}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:329,s1:311,s2:293,s3:275,s4:257,s5:239,s6:221,s7:203,s8:185,s9:167,s10:149,s11:131,s12:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[347]} run data modify entity @s data.gomoku.win append value 347
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:329,s1:311,s2:293,s3:275,s4:257,s5:239,s6:221,s7:203,s8:185,s9:167,s10:149,s11:131,s12:113}
