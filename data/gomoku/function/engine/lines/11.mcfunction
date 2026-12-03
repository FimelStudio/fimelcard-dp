execute unless score #b11 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:10,s1:9,s2:8,s3:7,s4:6,s5:5,s6:4,s7:3,s8:2,s9:1,s10:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:12,s1:13,s2:14,s3:15,s4:16,s5:17,s6:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[11]} run data modify entity @s data.gomoku.win append value 11
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:10,s1:9,s2:8,s3:7,s4:6,s5:5,s6:4,s7:3,s8:2,s9:1,s10:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:12,s1:13,s2:14,s3:15,s4:16,s5:17,s6:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:30,s1:49,s2:68,s3:87,s4:106,s5:125,s6:144,s7:163,s8:182,s9:201,s10:220,s11:239,s12:258,s13:277,s14:296,s15:315,s16:334,s17:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[11]} run data modify entity @s data.gomoku.win append value 11
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:30,s1:49,s2:68,s3:87,s4:106,s5:125,s6:144,s7:163,s8:182,s9:201,s10:220,s11:239,s12:258,s13:277,s14:296,s15:315,s16:334,s17:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:31,s1:51,s2:71,s3:91,s4:111,s5:131,s6:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[11]} run data modify entity @s data.gomoku.win append value 11
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:31,s1:51,s2:71,s3:91,s4:111,s5:131,s6:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:29,s1:47,s2:65,s3:83,s4:101,s5:119,s6:137,s7:155,s8:173,s9:191,s10:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[11]} run data modify entity @s data.gomoku.win append value 11
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:29,s1:47,s2:65,s3:83,s4:101,s5:119,s6:137,s7:155,s8:173,s9:191,s10:209}
