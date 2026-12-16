execute unless score #b59 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:58,s1:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:60,s1:61,s2:62,s3:63,s4:64,s5:65,s6:66,s7:67,s8:68,s9:69,s10:70,s11:71,s12:72,s13:73,s14:74,s15:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[59]} run data modify entity @s data.gomoku.win append value 59
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:58,s1:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:60,s1:61,s2:62,s3:63,s4:64,s5:65,s6:66,s7:67,s8:68,s9:69,s10:70,s11:71,s12:72,s13:73,s14:74,s15:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:40,s1:21,s2:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:78,s1:97,s2:116,s3:135,s4:154,s5:173,s6:192,s7:211,s8:230,s9:249,s10:268,s11:287,s12:306,s13:325,s14:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[59]} run data modify entity @s data.gomoku.win append value 59
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:40,s1:21,s2:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:78,s1:97,s2:116,s3:135,s4:154,s5:173,s6:192,s7:211,s8:230,s9:249,s10:268,s11:287,s12:306,s13:325,s14:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:39,s1:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:79,s1:99,s2:119,s3:139,s4:159,s5:179,s6:199,s7:219,s8:239,s9:259,s10:279,s11:299,s12:319,s13:339,s14:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[59]} run data modify entity @s data.gomoku.win append value 59
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:39,s1:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:79,s1:99,s2:119,s3:139,s4:159,s5:179,s6:199,s7:219,s8:239,s9:259,s10:279,s11:299,s12:319,s13:339,s14:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:77,s1:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:41,s1:23,s2:5}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[59]} run data modify entity @s data.gomoku.win append value 59
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:77,s1:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:41,s1:23,s2:5}
