execute unless score #b99 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:98,s1:97,s2:96,s3:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:100,s1:101,s2:102,s3:103,s4:104,s5:105,s6:106,s7:107,s8:108,s9:109,s10:110,s11:111,s12:112,s13:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[99]} run data modify entity @s data.gomoku.win append value 99
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:98,s1:97,s2:96,s3:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:100,s1:101,s2:102,s3:103,s4:104,s5:105,s6:106,s7:107,s8:108,s9:109,s10:110,s11:111,s12:112,s13:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:80,s1:61,s2:42,s3:23,s4:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:118,s1:137,s2:156,s3:175,s4:194,s5:213,s6:232,s7:251,s8:270,s9:289,s10:308,s11:327,s12:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[99]} run data modify entity @s data.gomoku.win append value 99
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:80,s1:61,s2:42,s3:23,s4:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:118,s1:137,s2:156,s3:175,s4:194,s5:213,s6:232,s7:251,s8:270,s9:289,s10:308,s11:327,s12:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:79,s1:59,s2:39,s3:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:119,s1:139,s2:159,s3:179,s4:199,s5:219,s6:239,s7:259,s8:279,s9:299,s10:319,s11:339,s12:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[99]} run data modify entity @s data.gomoku.win append value 99
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:79,s1:59,s2:39,s3:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:119,s1:139,s2:159,s3:179,s4:199,s5:219,s6:239,s7:259,s8:279,s9:299,s10:319,s11:339,s12:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:117,s1:135,s2:153,s3:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:81,s1:63,s2:45,s3:27,s4:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[99]} run data modify entity @s data.gomoku.win append value 99
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:117,s1:135,s2:153,s3:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:81,s1:63,s2:45,s3:27,s4:9}
