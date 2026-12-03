execute unless score #b69 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:68,s1:67,s2:66,s3:65,s4:64,s5:63,s6:62,s7:61,s8:60,s9:59,s10:58,s11:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:70,s1:71,s2:72,s3:73,s4:74,s5:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[69]} run data modify entity @s data.gomoku.win append value 69
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:68,s1:67,s2:66,s3:65,s4:64,s5:63,s6:62,s7:61,s8:60,s9:59,s10:58,s11:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:70,s1:71,s2:72,s3:73,s4:74,s5:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:50,s1:31,s2:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:88,s1:107,s2:126,s3:145,s4:164,s5:183,s6:202,s7:221,s8:240,s9:259,s10:278,s11:297,s12:316,s13:335,s14:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[69]} run data modify entity @s data.gomoku.win append value 69
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:50,s1:31,s2:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:88,s1:107,s2:126,s3:145,s4:164,s5:183,s6:202,s7:221,s8:240,s9:259,s10:278,s11:297,s12:316,s13:335,s14:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:49,s1:29,s2:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:89,s1:109,s2:129,s3:149,s4:169,s5:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[69]} run data modify entity @s data.gomoku.win append value 69
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:49,s1:29,s2:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:89,s1:109,s2:129,s3:149,s4:169,s5:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:87,s1:105,s2:123,s3:141,s4:159,s5:177,s6:195,s7:213,s8:231,s9:249,s10:267,s11:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:51,s1:33,s2:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[69]} run data modify entity @s data.gomoku.win append value 69
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:87,s1:105,s2:123,s3:141,s4:159,s5:177,s6:195,s7:213,s8:231,s9:249,s10:267,s11:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:51,s1:33,s2:15}
