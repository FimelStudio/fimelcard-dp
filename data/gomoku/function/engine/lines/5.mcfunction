execute unless score #b5 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:4,s1:3,s2:2,s3:1,s4:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:6,s1:7,s2:8,s3:9,s4:10,s5:11,s6:12,s7:13,s8:14,s9:15,s10:16,s11:17,s12:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[5]} run data modify entity @s data.gomoku.win append value 5
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:4,s1:3,s2:2,s3:1,s4:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:6,s1:7,s2:8,s3:9,s4:10,s5:11,s6:12,s7:13,s8:14,s9:15,s10:16,s11:17,s12:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:24,s1:43,s2:62,s3:81,s4:100,s5:119,s6:138,s7:157,s8:176,s9:195,s10:214,s11:233,s12:252,s13:271,s14:290,s15:309,s16:328,s17:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[5]} run data modify entity @s data.gomoku.win append value 5
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:24,s1:43,s2:62,s3:81,s4:100,s5:119,s6:138,s7:157,s8:176,s9:195,s10:214,s11:233,s12:252,s13:271,s14:290,s15:309,s16:328,s17:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:25,s1:45,s2:65,s3:85,s4:105,s5:125,s6:145,s7:165,s8:185,s9:205,s10:225,s11:245,s12:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[5]} run data modify entity @s data.gomoku.win append value 5
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:25,s1:45,s2:65,s3:85,s4:105,s5:125,s6:145,s7:165,s8:185,s9:205,s10:225,s11:245,s12:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:23,s1:41,s2:59,s3:77,s4:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[5]} run data modify entity @s data.gomoku.win append value 5
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:23,s1:41,s2:59,s3:77,s4:95}
