execute unless score #b66 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:65,s1:64,s2:63,s3:62,s4:61,s5:60,s6:59,s7:58,s8:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:67,s1:68,s2:69,s3:70,s4:71,s5:72,s6:73,s7:74,s8:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[66]} run data modify entity @s data.gomoku.win append value 66
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:65,s1:64,s2:63,s3:62,s4:61,s5:60,s6:59,s7:58,s8:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:67,s1:68,s2:69,s3:70,s4:71,s5:72,s6:73,s7:74,s8:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:47,s1:28,s2:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:85,s1:104,s2:123,s3:142,s4:161,s5:180,s6:199,s7:218,s8:237,s9:256,s10:275,s11:294,s12:313,s13:332,s14:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[66]} run data modify entity @s data.gomoku.win append value 66
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:47,s1:28,s2:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:85,s1:104,s2:123,s3:142,s4:161,s5:180,s6:199,s7:218,s8:237,s9:256,s10:275,s11:294,s12:313,s13:332,s14:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:46,s1:26,s2:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:86,s1:106,s2:126,s3:146,s4:166,s5:186,s6:206,s7:226,s8:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[66]} run data modify entity @s data.gomoku.win append value 66
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:46,s1:26,s2:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:86,s1:106,s2:126,s3:146,s4:166,s5:186,s6:206,s7:226,s8:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:84,s1:102,s2:120,s3:138,s4:156,s5:174,s6:192,s7:210,s8:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:48,s1:30,s2:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[66]} run data modify entity @s data.gomoku.win append value 66
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:84,s1:102,s2:120,s3:138,s4:156,s5:174,s6:192,s7:210,s8:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:48,s1:30,s2:12}
