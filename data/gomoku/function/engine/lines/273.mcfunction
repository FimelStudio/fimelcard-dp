execute unless score #b273 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:272,s1:271,s2:270,s3:269,s4:268,s5:267,s6:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:274,s1:275,s2:276,s3:277,s4:278,s5:279,s6:280,s7:281,s8:282,s9:283,s10:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[273]} run data modify entity @s data.gomoku.win append value 273
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:272,s1:271,s2:270,s3:269,s4:268,s5:267,s6:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:274,s1:275,s2:276,s3:277,s4:278,s5:279,s6:280,s7:281,s8:282,s9:283,s10:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:254,s1:235,s2:216,s3:197,s4:178,s5:159,s6:140,s7:121,s8:102,s9:83,s10:64,s11:45,s12:26,s13:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:292,s1:311,s2:330,s3:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[273]} run data modify entity @s data.gomoku.win append value 273
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:254,s1:235,s2:216,s3:197,s4:178,s5:159,s6:140,s7:121,s8:102,s9:83,s10:64,s11:45,s12:26,s13:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:292,s1:311,s2:330,s3:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:253,s1:233,s2:213,s3:193,s4:173,s5:153,s6:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:293,s1:313,s2:333,s3:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[273]} run data modify entity @s data.gomoku.win append value 273
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:253,s1:233,s2:213,s3:193,s4:173,s5:153,s6:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:293,s1:313,s2:333,s3:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:291,s1:309,s2:327,s3:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:255,s1:237,s2:219,s3:201,s4:183,s5:165,s6:147,s7:129,s8:111,s9:93,s10:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[273]} run data modify entity @s data.gomoku.win append value 273
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:291,s1:309,s2:327,s3:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:255,s1:237,s2:219,s3:201,s4:183,s5:165,s6:147,s7:129,s8:111,s9:93,s10:75}
