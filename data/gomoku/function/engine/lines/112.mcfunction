execute unless score #b112 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:111,s1:110,s2:109,s3:108,s4:107,s5:106,s6:105,s7:104,s8:103,s9:102,s10:101,s11:100,s12:99,s13:98,s14:97,s15:96,s16:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[112]} run data modify entity @s data.gomoku.win append value 112
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:111,s1:110,s2:109,s3:108,s4:107,s5:106,s6:105,s7:104,s8:103,s9:102,s10:101,s11:100,s12:99,s13:98,s14:97,s15:96,s16:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:93,s1:74,s2:55,s3:36,s4:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:131,s1:150,s2:169,s3:188,s4:207,s5:226,s6:245,s7:264,s8:283,s9:302,s10:321,s11:340,s12:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[112]} run data modify entity @s data.gomoku.win append value 112
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:93,s1:74,s2:55,s3:36,s4:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:131,s1:150,s2:169,s3:188,s4:207,s5:226,s6:245,s7:264,s8:283,s9:302,s10:321,s11:340,s12:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:92,s1:72,s2:52,s3:32,s4:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[112]} run data modify entity @s data.gomoku.win append value 112
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:92,s1:72,s2:52,s3:32,s4:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:130,s1:148,s2:166,s3:184,s4:202,s5:220,s6:238,s7:256,s8:274,s9:292,s10:310,s11:328,s12:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[112]} run data modify entity @s data.gomoku.win append value 112
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:130,s1:148,s2:166,s3:184,s4:202,s5:220,s6:238,s7:256,s8:274,s9:292,s10:310,s11:328,s12:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:94}
