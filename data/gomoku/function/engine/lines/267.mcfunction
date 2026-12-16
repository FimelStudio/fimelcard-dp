execute unless score #b267 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:268,s1:269,s2:270,s3:271,s4:272,s5:273,s6:274,s7:275,s8:276,s9:277,s10:278,s11:279,s12:280,s13:281,s14:282,s15:283,s16:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[267]} run data modify entity @s data.gomoku.win append value 267
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:268,s1:269,s2:270,s3:271,s4:272,s5:273,s6:274,s7:275,s8:276,s9:277,s10:278,s11:279,s12:280,s13:281,s14:282,s15:283,s16:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:248,s1:229,s2:210,s3:191,s4:172,s5:153,s6:134,s7:115,s8:96,s9:77,s10:58,s11:39,s12:20,s13:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:286,s1:305,s2:324,s3:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[267]} run data modify entity @s data.gomoku.win append value 267
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:248,s1:229,s2:210,s3:191,s4:172,s5:153,s6:134,s7:115,s8:96,s9:77,s10:58,s11:39,s12:20,s13:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:286,s1:305,s2:324,s3:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:287,s1:307,s2:327,s3:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[267]} run data modify entity @s data.gomoku.win append value 267
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:287,s1:307,s2:327,s3:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:249,s1:231,s2:213,s3:195,s4:177,s5:159,s6:141,s7:123,s8:105,s9:87,s10:69,s11:51,s12:33,s13:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[267]} run data modify entity @s data.gomoku.win append value 267
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:249,s1:231,s2:213,s3:195,s4:177,s5:159,s6:141,s7:123,s8:105,s9:87,s10:69,s11:51,s12:33,s13:15}
