execute unless score #b86 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:85,s1:84,s2:83,s3:82,s4:81,s5:80,s6:79,s7:78,s8:77,s9:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:87,s1:88,s2:89,s3:90,s4:91,s5:92,s6:93,s7:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[86]} run data modify entity @s data.gomoku.win append value 86
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:85,s1:84,s2:83,s3:82,s4:81,s5:80,s6:79,s7:78,s8:77,s9:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:87,s1:88,s2:89,s3:90,s4:91,s5:92,s6:93,s7:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:67,s1:48,s2:29,s3:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:105,s1:124,s2:143,s3:162,s4:181,s5:200,s6:219,s7:238,s8:257,s9:276,s10:295,s11:314,s12:333,s13:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[86]} run data modify entity @s data.gomoku.win append value 86
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:67,s1:48,s2:29,s3:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:105,s1:124,s2:143,s3:162,s4:181,s5:200,s6:219,s7:238,s8:257,s9:276,s10:295,s11:314,s12:333,s13:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:66,s1:46,s2:26,s3:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:106,s1:126,s2:146,s3:166,s4:186,s5:206,s6:226,s7:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[86]} run data modify entity @s data.gomoku.win append value 86
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:66,s1:46,s2:26,s3:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:106,s1:126,s2:146,s3:166,s4:186,s5:206,s6:226,s7:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:104,s1:122,s2:140,s3:158,s4:176,s5:194,s6:212,s7:230,s8:248,s9:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:68,s1:50,s2:32,s3:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[86]} run data modify entity @s data.gomoku.win append value 86
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:104,s1:122,s2:140,s3:158,s4:176,s5:194,s6:212,s7:230,s8:248,s9:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:68,s1:50,s2:32,s3:14}
