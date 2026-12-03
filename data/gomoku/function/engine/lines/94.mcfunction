execute unless score #b94 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:93,s1:92,s2:91,s3:90,s4:89,s5:88,s6:87,s7:86,s8:85,s9:84,s10:83,s11:82,s12:81,s13:80,s14:79,s15:78,s16:77,s17:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[94]} run data modify entity @s data.gomoku.win append value 94
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:93,s1:92,s2:91,s3:90,s4:89,s5:88,s6:87,s7:86,s8:85,s9:84,s10:83,s11:82,s12:81,s13:80,s14:79,s15:78,s16:77,s17:76}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:75,s1:56,s2:37,s3:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:113,s1:132,s2:151,s3:170,s4:189,s5:208,s6:227,s7:246,s8:265,s9:284,s10:303,s11:322,s12:341,s13:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[94]} run data modify entity @s data.gomoku.win append value 94
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:75,s1:56,s2:37,s3:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:113,s1:132,s2:151,s3:170,s4:189,s5:208,s6:227,s7:246,s8:265,s9:284,s10:303,s11:322,s12:341,s13:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:74,s1:54,s2:34,s3:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[94]} run data modify entity @s data.gomoku.win append value 94
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:74,s1:54,s2:34,s3:14}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:112,s1:130,s2:148,s3:166,s4:184,s5:202,s6:220,s7:238,s8:256,s9:274,s10:292,s11:310,s12:328,s13:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[94]} run data modify entity @s data.gomoku.win append value 94
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:112,s1:130,s2:148,s3:166,s4:184,s5:202,s6:220,s7:238,s8:256,s9:274,s10:292,s11:310,s12:328,s13:346}
