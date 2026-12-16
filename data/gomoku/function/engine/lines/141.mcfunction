execute unless score #b141 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:140,s1:139,s2:138,s3:137,s4:136,s5:135,s6:134,s7:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:142,s1:143,s2:144,s3:145,s4:146,s5:147,s6:148,s7:149,s8:150,s9:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[141]} run data modify entity @s data.gomoku.win append value 141
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:140,s1:139,s2:138,s3:137,s4:136,s5:135,s6:134,s7:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:142,s1:143,s2:144,s3:145,s4:146,s5:147,s6:148,s7:149,s8:150,s9:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:122,s1:103,s2:84,s3:65,s4:46,s5:27,s6:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:160,s1:179,s2:198,s3:217,s4:236,s5:255,s6:274,s7:293,s8:312,s9:331,s10:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[141]} run data modify entity @s data.gomoku.win append value 141
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:122,s1:103,s2:84,s3:65,s4:46,s5:27,s6:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:160,s1:179,s2:198,s3:217,s4:236,s5:255,s6:274,s7:293,s8:312,s9:331,s10:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:121,s1:101,s2:81,s3:61,s4:41,s5:21,s6:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:161,s1:181,s2:201,s3:221,s4:241,s5:261,s6:281,s7:301,s8:321,s9:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[141]} run data modify entity @s data.gomoku.win append value 141
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:121,s1:101,s2:81,s3:61,s4:41,s5:21,s6:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:161,s1:181,s2:201,s3:221,s4:241,s5:261,s6:281,s7:301,s8:321,s9:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:159,s1:177,s2:195,s3:213,s4:231,s5:249,s6:267,s7:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:123,s1:105,s2:87,s3:69,s4:51,s5:33,s6:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[141]} run data modify entity @s data.gomoku.win append value 141
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:159,s1:177,s2:195,s3:213,s4:231,s5:249,s6:267,s7:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:123,s1:105,s2:87,s3:69,s4:51,s5:33,s6:15}
