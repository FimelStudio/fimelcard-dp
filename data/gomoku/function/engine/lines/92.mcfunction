execute unless score #b92 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:91,s1:90,s2:89,s3:88,s4:87,s5:86,s6:85,s7:84,s8:83,s9:82,s10:81,s11:80,s12:79,s13:78,s14:77,s15:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:93,s1:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[92]} run data modify entity @s data.gomoku.win append value 92
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:91,s1:90,s2:89,s3:88,s4:87,s5:86,s6:85,s7:84,s8:83,s9:82,s10:81,s11:80,s12:79,s13:78,s14:77,s15:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:93,s1:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:73,s1:54,s2:35,s3:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:111,s1:130,s2:149,s3:168,s4:187,s5:206,s6:225,s7:244,s8:263,s9:282,s10:301,s11:320,s12:339,s13:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[92]} run data modify entity @s data.gomoku.win append value 92
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:73,s1:54,s2:35,s3:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:111,s1:130,s2:149,s3:168,s4:187,s5:206,s6:225,s7:244,s8:263,s9:282,s10:301,s11:320,s12:339,s13:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:72,s1:52,s2:32,s3:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:112,s1:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[92]} run data modify entity @s data.gomoku.win append value 92
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:72,s1:52,s2:32,s3:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:112,s1:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:110,s1:128,s2:146,s3:164,s4:182,s5:200,s6:218,s7:236,s8:254,s9:272,s10:290,s11:308,s12:326,s13:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:74,s1:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[92]} run data modify entity @s data.gomoku.win append value 92
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:110,s1:128,s2:146,s3:164,s4:182,s5:200,s6:218,s7:236,s8:254,s9:272,s10:290,s11:308,s12:326,s13:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:74,s1:56}
