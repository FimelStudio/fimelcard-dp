execute unless score #b239 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:238,s1:237,s2:236,s3:235,s4:234,s5:233,s6:232,s7:231,s8:230,s9:229,s10:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:240,s1:241,s2:242,s3:243,s4:244,s5:245,s6:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[239]} run data modify entity @s data.gomoku.win append value 239
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:238,s1:237,s2:236,s3:235,s4:234,s5:233,s6:232,s7:231,s8:230,s9:229,s10:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:240,s1:241,s2:242,s3:243,s4:244,s5:245,s6:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:220,s1:201,s2:182,s3:163,s4:144,s5:125,s6:106,s7:87,s8:68,s9:49,s10:30,s11:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:258,s1:277,s2:296,s3:315,s4:334,s5:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[239]} run data modify entity @s data.gomoku.win append value 239
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:220,s1:201,s2:182,s3:163,s4:144,s5:125,s6:106,s7:87,s8:68,s9:49,s10:30,s11:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:258,s1:277,s2:296,s3:315,s4:334,s5:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:219,s1:199,s2:179,s3:159,s4:139,s5:119,s6:99,s7:79,s8:59,s9:39,s10:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:259,s1:279,s2:299,s3:319,s4:339,s5:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[239]} run data modify entity @s data.gomoku.win append value 239
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:219,s1:199,s2:179,s3:159,s4:139,s5:119,s6:99,s7:79,s8:59,s9:39,s10:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:259,s1:279,s2:299,s3:319,s4:339,s5:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:257,s1:275,s2:293,s3:311,s4:329,s5:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:221,s1:203,s2:185,s3:167,s4:149,s5:131,s6:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[239]} run data modify entity @s data.gomoku.win append value 239
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:257,s1:275,s2:293,s3:311,s4:329,s5:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:221,s1:203,s2:185,s3:167,s4:149,s5:131,s6:113}
