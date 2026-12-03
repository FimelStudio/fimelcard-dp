execute unless score #b95 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:96,s1:97,s2:98,s3:99,s4:100,s5:101,s6:102,s7:103,s8:104,s9:105,s10:106,s11:107,s12:108,s13:109,s14:110,s15:111,s16:112,s17:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[95]} run data modify entity @s data.gomoku.win append value 95
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:96,s1:97,s2:98,s3:99,s4:100,s5:101,s6:102,s7:103,s8:104,s9:105,s10:106,s11:107,s12:108,s13:109,s14:110,s15:111,s16:112,s17:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:76,s1:57,s2:38,s3:19,s4:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:114,s1:133,s2:152,s3:171,s4:190,s5:209,s6:228,s7:247,s8:266,s9:285,s10:304,s11:323,s12:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[95]} run data modify entity @s data.gomoku.win append value 95
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:76,s1:57,s2:38,s3:19,s4:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:114,s1:133,s2:152,s3:171,s4:190,s5:209,s6:228,s7:247,s8:266,s9:285,s10:304,s11:323,s12:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:115,s1:135,s2:155,s3:175,s4:195,s5:215,s6:235,s7:255,s8:275,s9:295,s10:315,s11:335,s12:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[95]} run data modify entity @s data.gomoku.win append value 95
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:115,s1:135,s2:155,s3:175,s4:195,s5:215,s6:235,s7:255,s8:275,s9:295,s10:315,s11:335,s12:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:77,s1:59,s2:41,s3:23,s4:5}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[95]} run data modify entity @s data.gomoku.win append value 95
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:77,s1:59,s2:41,s3:23,s4:5}
