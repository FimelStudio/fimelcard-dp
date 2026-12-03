execute unless score #b87 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:86,s1:85,s2:84,s3:83,s4:82,s5:81,s6:80,s7:79,s8:78,s9:77,s10:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:88,s1:89,s2:90,s3:91,s4:92,s5:93,s6:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[87]} run data modify entity @s data.gomoku.win append value 87
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:86,s1:85,s2:84,s3:83,s4:82,s5:81,s6:80,s7:79,s8:78,s9:77,s10:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:88,s1:89,s2:90,s3:91,s4:92,s5:93,s6:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:68,s1:49,s2:30,s3:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:106,s1:125,s2:144,s3:163,s4:182,s5:201,s6:220,s7:239,s8:258,s9:277,s10:296,s11:315,s12:334,s13:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[87]} run data modify entity @s data.gomoku.win append value 87
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:68,s1:49,s2:30,s3:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:106,s1:125,s2:144,s3:163,s4:182,s5:201,s6:220,s7:239,s8:258,s9:277,s10:296,s11:315,s12:334,s13:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:67,s1:47,s2:27,s3:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:107,s1:127,s2:147,s3:167,s4:187,s5:207,s6:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[87]} run data modify entity @s data.gomoku.win append value 87
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:67,s1:47,s2:27,s3:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:107,s1:127,s2:147,s3:167,s4:187,s5:207,s6:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:105,s1:123,s2:141,s3:159,s4:177,s5:195,s6:213,s7:231,s8:249,s9:267,s10:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:69,s1:51,s2:33,s3:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[87]} run data modify entity @s data.gomoku.win append value 87
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:105,s1:123,s2:141,s3:159,s4:177,s5:195,s6:213,s7:231,s8:249,s9:267,s10:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:69,s1:51,s2:33,s3:15}
