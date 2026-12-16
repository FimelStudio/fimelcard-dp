execute unless score #b88 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:87,s1:86,s2:85,s3:84,s4:83,s5:82,s6:81,s7:80,s8:79,s9:78,s10:77,s11:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:89,s1:90,s2:91,s3:92,s4:93,s5:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[88]} run data modify entity @s data.gomoku.win append value 88
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:87,s1:86,s2:85,s3:84,s4:83,s5:82,s6:81,s7:80,s8:79,s9:78,s10:77,s11:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:89,s1:90,s2:91,s3:92,s4:93,s5:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:69,s1:50,s2:31,s3:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:107,s1:126,s2:145,s3:164,s4:183,s5:202,s6:221,s7:240,s8:259,s9:278,s10:297,s11:316,s12:335,s13:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[88]} run data modify entity @s data.gomoku.win append value 88
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:69,s1:50,s2:31,s3:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:107,s1:126,s2:145,s3:164,s4:183,s5:202,s6:221,s7:240,s8:259,s9:278,s10:297,s11:316,s12:335,s13:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:68,s1:48,s2:28,s3:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:108,s1:128,s2:148,s3:168,s4:188,s5:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[88]} run data modify entity @s data.gomoku.win append value 88
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:68,s1:48,s2:28,s3:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:108,s1:128,s2:148,s3:168,s4:188,s5:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:106,s1:124,s2:142,s3:160,s4:178,s5:196,s6:214,s7:232,s8:250,s9:268,s10:286,s11:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:70,s1:52,s2:34,s3:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[88]} run data modify entity @s data.gomoku.win append value 88
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:106,s1:124,s2:142,s3:160,s4:178,s5:196,s6:214,s7:232,s8:250,s9:268,s10:286,s11:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:70,s1:52,s2:34,s3:16}
