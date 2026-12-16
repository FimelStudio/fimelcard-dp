execute unless score #b315 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:314,s1:313,s2:312,s3:311,s4:310,s5:309,s6:308,s7:307,s8:306,s9:305,s10:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:316,s1:317,s2:318,s3:319,s4:320,s5:321,s6:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[315]} run data modify entity @s data.gomoku.win append value 315
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:314,s1:313,s2:312,s3:311,s4:310,s5:309,s6:308,s7:307,s8:306,s9:305,s10:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:316,s1:317,s2:318,s3:319,s4:320,s5:321,s6:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:296,s1:277,s2:258,s3:239,s4:220,s5:201,s6:182,s7:163,s8:144,s9:125,s10:106,s11:87,s12:68,s13:49,s14:30,s15:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:334,s1:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[315]} run data modify entity @s data.gomoku.win append value 315
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:296,s1:277,s2:258,s3:239,s4:220,s5:201,s6:182,s7:163,s8:144,s9:125,s10:106,s11:87,s12:68,s13:49,s14:30,s15:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:334,s1:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:295,s1:275,s2:255,s3:235,s4:215,s5:195,s6:175,s7:155,s8:135,s9:115,s10:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:335,s1:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[315]} run data modify entity @s data.gomoku.win append value 315
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:295,s1:275,s2:255,s3:235,s4:215,s5:195,s6:175,s7:155,s8:135,s9:115,s10:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:335,s1:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:333,s1:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:297,s1:279,s2:261,s3:243,s4:225,s5:207,s6:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[315]} run data modify entity @s data.gomoku.win append value 315
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:333,s1:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:297,s1:279,s2:261,s3:243,s4:225,s5:207,s6:189}
