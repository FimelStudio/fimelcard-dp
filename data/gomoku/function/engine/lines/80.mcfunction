execute unless score #b80 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:79,s1:78,s2:77,s3:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:81,s1:82,s2:83,s3:84,s4:85,s5:86,s6:87,s7:88,s8:89,s9:90,s10:91,s11:92,s12:93,s13:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[80]} run data modify entity @s data.gomoku.win append value 80
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:79,s1:78,s2:77,s3:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:81,s1:82,s2:83,s3:84,s4:85,s5:86,s6:87,s7:88,s8:89,s9:90,s10:91,s11:92,s12:93,s13:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:61,s1:42,s2:23,s3:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:99,s1:118,s2:137,s3:156,s4:175,s5:194,s6:213,s7:232,s8:251,s9:270,s10:289,s11:308,s12:327,s13:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[80]} run data modify entity @s data.gomoku.win append value 80
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:61,s1:42,s2:23,s3:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:99,s1:118,s2:137,s3:156,s4:175,s5:194,s6:213,s7:232,s8:251,s9:270,s10:289,s11:308,s12:327,s13:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:60,s1:40,s2:20,s3:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:100,s1:120,s2:140,s3:160,s4:180,s5:200,s6:220,s7:240,s8:260,s9:280,s10:300,s11:320,s12:340,s13:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[80]} run data modify entity @s data.gomoku.win append value 80
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:60,s1:40,s2:20,s3:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:100,s1:120,s2:140,s3:160,s4:180,s5:200,s6:220,s7:240,s8:260,s9:280,s10:300,s11:320,s12:340,s13:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:98,s1:116,s2:134,s3:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:62,s1:44,s2:26,s3:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[80]} run data modify entity @s data.gomoku.win append value 80
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:98,s1:116,s2:134,s3:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:62,s1:44,s2:26,s3:8}
