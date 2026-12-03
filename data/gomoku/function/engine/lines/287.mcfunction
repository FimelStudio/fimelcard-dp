execute unless score #b287 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:286,s1:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:288,s1:289,s2:290,s3:291,s4:292,s5:293,s6:294,s7:295,s8:296,s9:297,s10:298,s11:299,s12:300,s13:301,s14:302,s15:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[287]} run data modify entity @s data.gomoku.win append value 287
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:286,s1:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:288,s1:289,s2:290,s3:291,s4:292,s5:293,s6:294,s7:295,s8:296,s9:297,s10:298,s11:299,s12:300,s13:301,s14:302,s15:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:268,s1:249,s2:230,s3:211,s4:192,s5:173,s6:154,s7:135,s8:116,s9:97,s10:78,s11:59,s12:40,s13:21,s14:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:306,s1:325,s2:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[287]} run data modify entity @s data.gomoku.win append value 287
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:268,s1:249,s2:230,s3:211,s4:192,s5:173,s6:154,s7:135,s8:116,s9:97,s10:78,s11:59,s12:40,s13:21,s14:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:306,s1:325,s2:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:267,s1:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:307,s1:327,s2:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[287]} run data modify entity @s data.gomoku.win append value 287
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:267,s1:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:307,s1:327,s2:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:305,s1:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:269,s1:251,s2:233,s3:215,s4:197,s5:179,s6:161,s7:143,s8:125,s9:107,s10:89,s11:71,s12:53,s13:35,s14:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[287]} run data modify entity @s data.gomoku.win append value 287
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:305,s1:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:269,s1:251,s2:233,s3:215,s4:197,s5:179,s6:161,s7:143,s8:125,s9:107,s10:89,s11:71,s12:53,s13:35,s14:17}
