execute unless score #b103 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:102,s1:101,s2:100,s3:99,s4:98,s5:97,s6:96,s7:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:104,s1:105,s2:106,s3:107,s4:108,s5:109,s6:110,s7:111,s8:112,s9:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[103]} run data modify entity @s data.gomoku.win append value 103
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:102,s1:101,s2:100,s3:99,s4:98,s5:97,s6:96,s7:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:104,s1:105,s2:106,s3:107,s4:108,s5:109,s6:110,s7:111,s8:112,s9:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:84,s1:65,s2:46,s3:27,s4:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:122,s1:141,s2:160,s3:179,s4:198,s5:217,s6:236,s7:255,s8:274,s9:293,s10:312,s11:331,s12:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[103]} run data modify entity @s data.gomoku.win append value 103
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:84,s1:65,s2:46,s3:27,s4:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:122,s1:141,s2:160,s3:179,s4:198,s5:217,s6:236,s7:255,s8:274,s9:293,s10:312,s11:331,s12:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:83,s1:63,s2:43,s3:23,s4:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:123,s1:143,s2:163,s3:183,s4:203,s5:223,s6:243,s7:263,s8:283,s9:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[103]} run data modify entity @s data.gomoku.win append value 103
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:83,s1:63,s2:43,s3:23,s4:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:123,s1:143,s2:163,s3:183,s4:203,s5:223,s6:243,s7:263,s8:283,s9:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:121,s1:139,s2:157,s3:175,s4:193,s5:211,s6:229,s7:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:85,s1:67,s2:49,s3:31,s4:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[103]} run data modify entity @s data.gomoku.win append value 103
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:121,s1:139,s2:157,s3:175,s4:193,s5:211,s6:229,s7:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:85,s1:67,s2:49,s3:31,s4:13}
