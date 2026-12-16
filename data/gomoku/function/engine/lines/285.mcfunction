execute unless score #b285 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:286,s1:287,s2:288,s3:289,s4:290,s5:291,s6:292,s7:293,s8:294,s9:295,s10:296,s11:297,s12:298,s13:299,s14:300,s15:301,s16:302,s17:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[285]} run data modify entity @s data.gomoku.win append value 285
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:286,s1:287,s2:288,s3:289,s4:290,s5:291,s6:292,s7:293,s8:294,s9:295,s10:296,s11:297,s12:298,s13:299,s14:300,s15:301,s16:302,s17:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:266,s1:247,s2:228,s3:209,s4:190,s5:171,s6:152,s7:133,s8:114,s9:95,s10:76,s11:57,s12:38,s13:19,s14:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:304,s1:323,s2:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[285]} run data modify entity @s data.gomoku.win append value 285
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:266,s1:247,s2:228,s3:209,s4:190,s5:171,s6:152,s7:133,s8:114,s9:95,s10:76,s11:57,s12:38,s13:19,s14:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:304,s1:323,s2:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:305,s1:325,s2:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[285]} run data modify entity @s data.gomoku.win append value 285
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:305,s1:325,s2:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:267,s1:249,s2:231,s3:213,s4:195,s5:177,s6:159,s7:141,s8:123,s9:105,s10:87,s11:69,s12:51,s13:33,s14:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[285]} run data modify entity @s data.gomoku.win append value 285
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:267,s1:249,s2:231,s3:213,s4:195,s5:177,s6:159,s7:141,s8:123,s9:105,s10:87,s11:69,s12:51,s13:33,s14:15}
