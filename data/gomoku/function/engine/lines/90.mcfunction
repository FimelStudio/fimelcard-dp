execute unless score #b90 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:89,s1:88,s2:87,s3:86,s4:85,s5:84,s6:83,s7:82,s8:81,s9:80,s10:79,s11:78,s12:77,s13:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:91,s1:92,s2:93,s3:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[90]} run data modify entity @s data.gomoku.win append value 90
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:89,s1:88,s2:87,s3:86,s4:85,s5:84,s6:83,s7:82,s8:81,s9:80,s10:79,s11:78,s12:77,s13:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:91,s1:92,s2:93,s3:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:71,s1:52,s2:33,s3:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:109,s1:128,s2:147,s3:166,s4:185,s5:204,s6:223,s7:242,s8:261,s9:280,s10:299,s11:318,s12:337,s13:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[90]} run data modify entity @s data.gomoku.win append value 90
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:71,s1:52,s2:33,s3:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:109,s1:128,s2:147,s3:166,s4:185,s5:204,s6:223,s7:242,s8:261,s9:280,s10:299,s11:318,s12:337,s13:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:70,s1:50,s2:30,s3:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:110,s1:130,s2:150,s3:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[90]} run data modify entity @s data.gomoku.win append value 90
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:70,s1:50,s2:30,s3:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:110,s1:130,s2:150,s3:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:108,s1:126,s2:144,s3:162,s4:180,s5:198,s6:216,s7:234,s8:252,s9:270,s10:288,s11:306,s12:324,s13:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:72,s1:54,s2:36,s3:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[90]} run data modify entity @s data.gomoku.win append value 90
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:108,s1:126,s2:144,s3:162,s4:180,s5:198,s6:216,s7:234,s8:252,s9:270,s10:288,s11:306,s12:324,s13:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:72,s1:54,s2:36,s3:18}
