execute unless score #b257 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:256,s1:255,s2:254,s3:253,s4:252,s5:251,s6:250,s7:249,s8:248,s9:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:258,s1:259,s2:260,s3:261,s4:262,s5:263,s6:264,s7:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[257]} run data modify entity @s data.gomoku.win append value 257
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:256,s1:255,s2:254,s3:253,s4:252,s5:251,s6:250,s7:249,s8:248,s9:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:258,s1:259,s2:260,s3:261,s4:262,s5:263,s6:264,s7:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:238,s1:219,s2:200,s3:181,s4:162,s5:143,s6:124,s7:105,s8:86,s9:67,s10:48,s11:29,s12:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:276,s1:295,s2:314,s3:333,s4:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[257]} run data modify entity @s data.gomoku.win append value 257
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:238,s1:219,s2:200,s3:181,s4:162,s5:143,s6:124,s7:105,s8:86,s9:67,s10:48,s11:29,s12:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:276,s1:295,s2:314,s3:333,s4:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:237,s1:217,s2:197,s3:177,s4:157,s5:137,s6:117,s7:97,s8:77,s9:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:277,s1:297,s2:317,s3:337,s4:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[257]} run data modify entity @s data.gomoku.win append value 257
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:237,s1:217,s2:197,s3:177,s4:157,s5:137,s6:117,s7:97,s8:77,s9:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:277,s1:297,s2:317,s3:337,s4:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:275,s1:293,s2:311,s3:329,s4:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:239,s1:221,s2:203,s3:185,s4:167,s5:149,s6:131,s7:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[257]} run data modify entity @s data.gomoku.win append value 257
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:275,s1:293,s2:311,s3:329,s4:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:239,s1:221,s2:203,s3:185,s4:167,s5:149,s6:131,s7:113}
