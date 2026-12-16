execute unless score #b85 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:84,s1:83,s2:82,s3:81,s4:80,s5:79,s6:78,s7:77,s8:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:86,s1:87,s2:88,s3:89,s4:90,s5:91,s6:92,s7:93,s8:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[85]} run data modify entity @s data.gomoku.win append value 85
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:84,s1:83,s2:82,s3:81,s4:80,s5:79,s6:78,s7:77,s8:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:86,s1:87,s2:88,s3:89,s4:90,s5:91,s6:92,s7:93,s8:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:66,s1:47,s2:28,s3:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:104,s1:123,s2:142,s3:161,s4:180,s5:199,s6:218,s7:237,s8:256,s9:275,s10:294,s11:313,s12:332,s13:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[85]} run data modify entity @s data.gomoku.win append value 85
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:66,s1:47,s2:28,s3:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:104,s1:123,s2:142,s3:161,s4:180,s5:199,s6:218,s7:237,s8:256,s9:275,s10:294,s11:313,s12:332,s13:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:65,s1:45,s2:25,s3:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:105,s1:125,s2:145,s3:165,s4:185,s5:205,s6:225,s7:245,s8:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[85]} run data modify entity @s data.gomoku.win append value 85
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:65,s1:45,s2:25,s3:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:105,s1:125,s2:145,s3:165,s4:185,s5:205,s6:225,s7:245,s8:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:103,s1:121,s2:139,s3:157,s4:175,s5:193,s6:211,s7:229,s8:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:67,s1:49,s2:31,s3:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[85]} run data modify entity @s data.gomoku.win append value 85
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:103,s1:121,s2:139,s3:157,s4:175,s5:193,s6:211,s7:229,s8:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:67,s1:49,s2:31,s3:13}
