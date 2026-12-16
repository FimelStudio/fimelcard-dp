execute unless score #b77 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:78,s1:79,s2:80,s3:81,s4:82,s5:83,s6:84,s7:85,s8:86,s9:87,s10:88,s11:89,s12:90,s13:91,s14:92,s15:93,s16:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[77]} run data modify entity @s data.gomoku.win append value 77
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:78,s1:79,s2:80,s3:81,s4:82,s5:83,s6:84,s7:85,s8:86,s9:87,s10:88,s11:89,s12:90,s13:91,s14:92,s15:93,s16:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:58,s1:39,s2:20,s3:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:96,s1:115,s2:134,s3:153,s4:172,s5:191,s6:210,s7:229,s8:248,s9:267,s10:286,s11:305,s12:324,s13:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[77]} run data modify entity @s data.gomoku.win append value 77
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:58,s1:39,s2:20,s3:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:96,s1:115,s2:134,s3:153,s4:172,s5:191,s6:210,s7:229,s8:248,s9:267,s10:286,s11:305,s12:324,s13:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:97,s1:117,s2:137,s3:157,s4:177,s5:197,s6:217,s7:237,s8:257,s9:277,s10:297,s11:317,s12:337,s13:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[77]} run data modify entity @s data.gomoku.win append value 77
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:97,s1:117,s2:137,s3:157,s4:177,s5:197,s6:217,s7:237,s8:257,s9:277,s10:297,s11:317,s12:337,s13:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:59,s1:41,s2:23,s3:5}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[77]} run data modify entity @s data.gomoku.win append value 77
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:59,s1:41,s2:23,s3:5}
