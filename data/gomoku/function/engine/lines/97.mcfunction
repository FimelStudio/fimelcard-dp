execute unless score #b97 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:96,s1:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:98,s1:99,s2:100,s3:101,s4:102,s5:103,s6:104,s7:105,s8:106,s9:107,s10:108,s11:109,s12:110,s13:111,s14:112,s15:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[97]} run data modify entity @s data.gomoku.win append value 97
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:96,s1:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:98,s1:99,s2:100,s3:101,s4:102,s5:103,s6:104,s7:105,s8:106,s9:107,s10:108,s11:109,s12:110,s13:111,s14:112,s15:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:78,s1:59,s2:40,s3:21,s4:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:116,s1:135,s2:154,s3:173,s4:192,s5:211,s6:230,s7:249,s8:268,s9:287,s10:306,s11:325,s12:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[97]} run data modify entity @s data.gomoku.win append value 97
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:78,s1:59,s2:40,s3:21,s4:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:116,s1:135,s2:154,s3:173,s4:192,s5:211,s6:230,s7:249,s8:268,s9:287,s10:306,s11:325,s12:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:77,s1:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:117,s1:137,s2:157,s3:177,s4:197,s5:217,s6:237,s7:257,s8:277,s9:297,s10:317,s11:337,s12:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[97]} run data modify entity @s data.gomoku.win append value 97
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:77,s1:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:117,s1:137,s2:157,s3:177,s4:197,s5:217,s6:237,s7:257,s8:277,s9:297,s10:317,s11:337,s12:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:115,s1:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:79,s1:61,s2:43,s3:25,s4:7}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[97]} run data modify entity @s data.gomoku.win append value 97
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:115,s1:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:79,s1:61,s2:43,s3:25,s4:7}
