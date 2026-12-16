execute unless score #b145 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:144,s1:143,s2:142,s3:141,s4:140,s5:139,s6:138,s7:137,s8:136,s9:135,s10:134,s11:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:146,s1:147,s2:148,s3:149,s4:150,s5:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[145]} run data modify entity @s data.gomoku.win append value 145
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:144,s1:143,s2:142,s3:141,s4:140,s5:139,s6:138,s7:137,s8:136,s9:135,s10:134,s11:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:146,s1:147,s2:148,s3:149,s4:150,s5:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:126,s1:107,s2:88,s3:69,s4:50,s5:31,s6:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:164,s1:183,s2:202,s3:221,s4:240,s5:259,s6:278,s7:297,s8:316,s9:335,s10:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[145]} run data modify entity @s data.gomoku.win append value 145
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:126,s1:107,s2:88,s3:69,s4:50,s5:31,s6:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:164,s1:183,s2:202,s3:221,s4:240,s5:259,s6:278,s7:297,s8:316,s9:335,s10:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:125,s1:105,s2:85,s3:65,s4:45,s5:25,s6:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:165,s1:185,s2:205,s3:225,s4:245,s5:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[145]} run data modify entity @s data.gomoku.win append value 145
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:125,s1:105,s2:85,s3:65,s4:45,s5:25,s6:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:165,s1:185,s2:205,s3:225,s4:245,s5:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:163,s1:181,s2:199,s3:217,s4:235,s5:253,s6:271,s7:289,s8:307,s9:325,s10:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:127,s1:109,s2:91,s3:73,s4:55,s5:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[145]} run data modify entity @s data.gomoku.win append value 145
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:163,s1:181,s2:199,s3:217,s4:235,s5:253,s6:271,s7:289,s8:307,s9:325,s10:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:127,s1:109,s2:91,s3:73,s4:55,s5:37}
