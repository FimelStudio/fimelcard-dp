execute unless score #b125 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:124,s1:123,s2:122,s3:121,s4:120,s5:119,s6:118,s7:117,s8:116,s9:115,s10:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:126,s1:127,s2:128,s3:129,s4:130,s5:131,s6:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[125]} run data modify entity @s data.gomoku.win append value 125
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:124,s1:123,s2:122,s3:121,s4:120,s5:119,s6:118,s7:117,s8:116,s9:115,s10:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:126,s1:127,s2:128,s3:129,s4:130,s5:131,s6:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:106,s1:87,s2:68,s3:49,s4:30,s5:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:144,s1:163,s2:182,s3:201,s4:220,s5:239,s6:258,s7:277,s8:296,s9:315,s10:334,s11:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[125]} run data modify entity @s data.gomoku.win append value 125
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:106,s1:87,s2:68,s3:49,s4:30,s5:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:144,s1:163,s2:182,s3:201,s4:220,s5:239,s6:258,s7:277,s8:296,s9:315,s10:334,s11:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:105,s1:85,s2:65,s3:45,s4:25,s5:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:145,s1:165,s2:185,s3:205,s4:225,s5:245,s6:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[125]} run data modify entity @s data.gomoku.win append value 125
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:105,s1:85,s2:65,s3:45,s4:25,s5:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:145,s1:165,s2:185,s3:205,s4:225,s5:245,s6:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:143,s1:161,s2:179,s3:197,s4:215,s5:233,s6:251,s7:269,s8:287,s9:305,s10:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:107,s1:89,s2:71,s3:53,s4:35,s5:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[125]} run data modify entity @s data.gomoku.win append value 125
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:143,s1:161,s2:179,s3:197,s4:215,s5:233,s6:251,s7:269,s8:287,s9:305,s10:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:107,s1:89,s2:71,s3:53,s4:35,s5:17}
