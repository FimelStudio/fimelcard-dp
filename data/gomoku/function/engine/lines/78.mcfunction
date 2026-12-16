execute unless score #b78 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:77,s1:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:79,s1:80,s2:81,s3:82,s4:83,s5:84,s6:85,s7:86,s8:87,s9:88,s10:89,s11:90,s12:91,s13:92,s14:93,s15:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[78]} run data modify entity @s data.gomoku.win append value 78
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:77,s1:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:79,s1:80,s2:81,s3:82,s4:83,s5:84,s6:85,s7:86,s8:87,s9:88,s10:89,s11:90,s12:91,s13:92,s14:93,s15:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:59,s1:40,s2:21,s3:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:97,s1:116,s2:135,s3:154,s4:173,s5:192,s6:211,s7:230,s8:249,s9:268,s10:287,s11:306,s12:325,s13:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[78]} run data modify entity @s data.gomoku.win append value 78
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:59,s1:40,s2:21,s3:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:97,s1:116,s2:135,s3:154,s4:173,s5:192,s6:211,s7:230,s8:249,s9:268,s10:287,s11:306,s12:325,s13:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:58,s1:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:98,s1:118,s2:138,s3:158,s4:178,s5:198,s6:218,s7:238,s8:258,s9:278,s10:298,s11:318,s12:338,s13:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[78]} run data modify entity @s data.gomoku.win append value 78
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:58,s1:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:98,s1:118,s2:138,s3:158,s4:178,s5:198,s6:218,s7:238,s8:258,s9:278,s10:298,s11:318,s12:338,s13:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:96,s1:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:60,s1:42,s2:24,s3:6}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[78]} run data modify entity @s data.gomoku.win append value 78
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:96,s1:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:60,s1:42,s2:24,s3:6}
