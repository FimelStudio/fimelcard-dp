execute unless score #b25 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:24,s1:23,s2:22,s3:21,s4:20,s5:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:26,s1:27,s2:28,s3:29,s4:30,s5:31,s6:32,s7:33,s8:34,s9:35,s10:36,s11:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[25]} run data modify entity @s data.gomoku.win append value 25
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:24,s1:23,s2:22,s3:21,s4:20,s5:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:26,s1:27,s2:28,s3:29,s4:30,s5:31,s6:32,s7:33,s8:34,s9:35,s10:36,s11:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:44,s1:63,s2:82,s3:101,s4:120,s5:139,s6:158,s7:177,s8:196,s9:215,s10:234,s11:253,s12:272,s13:291,s14:310,s15:329,s16:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[25]} run data modify entity @s data.gomoku.win append value 25
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:44,s1:63,s2:82,s3:101,s4:120,s5:139,s6:158,s7:177,s8:196,s9:215,s10:234,s11:253,s12:272,s13:291,s14:310,s15:329,s16:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:45,s1:65,s2:85,s3:105,s4:125,s5:145,s6:165,s7:185,s8:205,s9:225,s10:245,s11:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[25]} run data modify entity @s data.gomoku.win append value 25
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:45,s1:65,s2:85,s3:105,s4:125,s5:145,s6:165,s7:185,s8:205,s9:225,s10:245,s11:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:43,s1:61,s2:79,s3:97,s4:115,s5:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:7}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[25]} run data modify entity @s data.gomoku.win append value 25
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:43,s1:61,s2:79,s3:97,s4:115,s5:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:7}
