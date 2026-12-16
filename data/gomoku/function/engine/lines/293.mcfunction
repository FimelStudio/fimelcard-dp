execute unless score #b293 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:292,s1:291,s2:290,s3:289,s4:288,s5:287,s6:286,s7:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:294,s1:295,s2:296,s3:297,s4:298,s5:299,s6:300,s7:301,s8:302,s9:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[293]} run data modify entity @s data.gomoku.win append value 293
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:292,s1:291,s2:290,s3:289,s4:288,s5:287,s6:286,s7:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:294,s1:295,s2:296,s3:297,s4:298,s5:299,s6:300,s7:301,s8:302,s9:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:274,s1:255,s2:236,s3:217,s4:198,s5:179,s6:160,s7:141,s8:122,s9:103,s10:84,s11:65,s12:46,s13:27,s14:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:312,s1:331,s2:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[293]} run data modify entity @s data.gomoku.win append value 293
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:274,s1:255,s2:236,s3:217,s4:198,s5:179,s6:160,s7:141,s8:122,s9:103,s10:84,s11:65,s12:46,s13:27,s14:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:312,s1:331,s2:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:273,s1:253,s2:233,s3:213,s4:193,s5:173,s6:153,s7:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:313,s1:333,s2:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[293]} run data modify entity @s data.gomoku.win append value 293
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:273,s1:253,s2:233,s3:213,s4:193,s5:173,s6:153,s7:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:313,s1:333,s2:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:311,s1:329,s2:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:275,s1:257,s2:239,s3:221,s4:203,s5:185,s6:167,s7:149,s8:131,s9:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[293]} run data modify entity @s data.gomoku.win append value 293
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:311,s1:329,s2:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:275,s1:257,s2:239,s3:221,s4:203,s5:185,s6:167,s7:149,s8:131,s9:113}
