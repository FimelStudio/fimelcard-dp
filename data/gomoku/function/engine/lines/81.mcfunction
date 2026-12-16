execute unless score #b81 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:80,s1:79,s2:78,s3:77,s4:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:82,s1:83,s2:84,s3:85,s4:86,s5:87,s6:88,s7:89,s8:90,s9:91,s10:92,s11:93,s12:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[81]} run data modify entity @s data.gomoku.win append value 81
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:80,s1:79,s2:78,s3:77,s4:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:82,s1:83,s2:84,s3:85,s4:86,s5:87,s6:88,s7:89,s8:90,s9:91,s10:92,s11:93,s12:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:62,s1:43,s2:24,s3:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:100,s1:119,s2:138,s3:157,s4:176,s5:195,s6:214,s7:233,s8:252,s9:271,s10:290,s11:309,s12:328,s13:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[81]} run data modify entity @s data.gomoku.win append value 81
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:62,s1:43,s2:24,s3:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:100,s1:119,s2:138,s3:157,s4:176,s5:195,s6:214,s7:233,s8:252,s9:271,s10:290,s11:309,s12:328,s13:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:61,s1:41,s2:21,s3:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:101,s1:121,s2:141,s3:161,s4:181,s5:201,s6:221,s7:241,s8:261,s9:281,s10:301,s11:321,s12:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[81]} run data modify entity @s data.gomoku.win append value 81
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:61,s1:41,s2:21,s3:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:101,s1:121,s2:141,s3:161,s4:181,s5:201,s6:221,s7:241,s8:261,s9:281,s10:301,s11:321,s12:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:99,s1:117,s2:135,s3:153,s4:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:63,s1:45,s2:27,s3:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[81]} run data modify entity @s data.gomoku.win append value 81
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:99,s1:117,s2:135,s3:153,s4:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:63,s1:45,s2:27,s3:9}
