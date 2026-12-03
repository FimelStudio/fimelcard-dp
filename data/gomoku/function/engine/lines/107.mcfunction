execute unless score #b107 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:106,s1:105,s2:104,s3:103,s4:102,s5:101,s6:100,s7:99,s8:98,s9:97,s10:96,s11:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:108,s1:109,s2:110,s3:111,s4:112,s5:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[107]} run data modify entity @s data.gomoku.win append value 107
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:106,s1:105,s2:104,s3:103,s4:102,s5:101,s6:100,s7:99,s8:98,s9:97,s10:96,s11:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:108,s1:109,s2:110,s3:111,s4:112,s5:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:88,s1:69,s2:50,s3:31,s4:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:126,s1:145,s2:164,s3:183,s4:202,s5:221,s6:240,s7:259,s8:278,s9:297,s10:316,s11:335,s12:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[107]} run data modify entity @s data.gomoku.win append value 107
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:88,s1:69,s2:50,s3:31,s4:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:126,s1:145,s2:164,s3:183,s4:202,s5:221,s6:240,s7:259,s8:278,s9:297,s10:316,s11:335,s12:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:87,s1:67,s2:47,s3:27,s4:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:127,s1:147,s2:167,s3:187,s4:207,s5:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[107]} run data modify entity @s data.gomoku.win append value 107
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:87,s1:67,s2:47,s3:27,s4:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:127,s1:147,s2:167,s3:187,s4:207,s5:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:125,s1:143,s2:161,s3:179,s4:197,s5:215,s6:233,s7:251,s8:269,s9:287,s10:305,s11:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:89,s1:71,s2:53,s3:35,s4:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[107]} run data modify entity @s data.gomoku.win append value 107
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:125,s1:143,s2:161,s3:179,s4:197,s5:215,s6:233,s7:251,s8:269,s9:287,s10:305,s11:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:89,s1:71,s2:53,s3:35,s4:17}
