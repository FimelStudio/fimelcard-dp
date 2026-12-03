execute unless score #b201 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:200,s1:199,s2:198,s3:197,s4:196,s5:195,s6:194,s7:193,s8:192,s9:191,s10:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:202,s1:203,s2:204,s3:205,s4:206,s5:207,s6:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[201]} run data modify entity @s data.gomoku.win append value 201
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:200,s1:199,s2:198,s3:197,s4:196,s5:195,s6:194,s7:193,s8:192,s9:191,s10:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:202,s1:203,s2:204,s3:205,s4:206,s5:207,s6:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:182,s1:163,s2:144,s3:125,s4:106,s5:87,s6:68,s7:49,s8:30,s9:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:220,s1:239,s2:258,s3:277,s4:296,s5:315,s6:334,s7:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[201]} run data modify entity @s data.gomoku.win append value 201
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:182,s1:163,s2:144,s3:125,s4:106,s5:87,s6:68,s7:49,s8:30,s9:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:220,s1:239,s2:258,s3:277,s4:296,s5:315,s6:334,s7:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:181,s1:161,s2:141,s3:121,s4:101,s5:81,s6:61,s7:41,s8:21,s9:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:221,s1:241,s2:261,s3:281,s4:301,s5:321,s6:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[201]} run data modify entity @s data.gomoku.win append value 201
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:181,s1:161,s2:141,s3:121,s4:101,s5:81,s6:61,s7:41,s8:21,s9:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:221,s1:241,s2:261,s3:281,s4:301,s5:321,s6:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:219,s1:237,s2:255,s3:273,s4:291,s5:309,s6:327,s7:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:183,s1:165,s2:147,s3:129,s4:111,s5:93,s6:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[201]} run data modify entity @s data.gomoku.win append value 201
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:219,s1:237,s2:255,s3:273,s4:291,s5:309,s6:327,s7:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:183,s1:165,s2:147,s3:129,s4:111,s5:93,s6:75}
