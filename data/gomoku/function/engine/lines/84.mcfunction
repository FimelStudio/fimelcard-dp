execute unless score #b84 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:83,s1:82,s2:81,s3:80,s4:79,s5:78,s6:77,s7:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:85,s1:86,s2:87,s3:88,s4:89,s5:90,s6:91,s7:92,s8:93,s9:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[84]} run data modify entity @s data.gomoku.win append value 84
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:83,s1:82,s2:81,s3:80,s4:79,s5:78,s6:77,s7:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:85,s1:86,s2:87,s3:88,s4:89,s5:90,s6:91,s7:92,s8:93,s9:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:65,s1:46,s2:27,s3:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:103,s1:122,s2:141,s3:160,s4:179,s5:198,s6:217,s7:236,s8:255,s9:274,s10:293,s11:312,s12:331,s13:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[84]} run data modify entity @s data.gomoku.win append value 84
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:65,s1:46,s2:27,s3:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:103,s1:122,s2:141,s3:160,s4:179,s5:198,s6:217,s7:236,s8:255,s9:274,s10:293,s11:312,s12:331,s13:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:64,s1:44,s2:24,s3:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:104,s1:124,s2:144,s3:164,s4:184,s5:204,s6:224,s7:244,s8:264,s9:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[84]} run data modify entity @s data.gomoku.win append value 84
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:64,s1:44,s2:24,s3:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:104,s1:124,s2:144,s3:164,s4:184,s5:204,s6:224,s7:244,s8:264,s9:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:102,s1:120,s2:138,s3:156,s4:174,s5:192,s6:210,s7:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:66,s1:48,s2:30,s3:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[84]} run data modify entity @s data.gomoku.win append value 84
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:102,s1:120,s2:138,s3:156,s4:174,s5:192,s6:210,s7:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:66,s1:48,s2:30,s3:12}
