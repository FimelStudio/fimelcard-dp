execute unless score #b105 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:104,s1:103,s2:102,s3:101,s4:100,s5:99,s6:98,s7:97,s8:96,s9:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:106,s1:107,s2:108,s3:109,s4:110,s5:111,s6:112,s7:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[105]} run data modify entity @s data.gomoku.win append value 105
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:104,s1:103,s2:102,s3:101,s4:100,s5:99,s6:98,s7:97,s8:96,s9:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:106,s1:107,s2:108,s3:109,s4:110,s5:111,s6:112,s7:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:86,s1:67,s2:48,s3:29,s4:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:124,s1:143,s2:162,s3:181,s4:200,s5:219,s6:238,s7:257,s8:276,s9:295,s10:314,s11:333,s12:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[105]} run data modify entity @s data.gomoku.win append value 105
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:86,s1:67,s2:48,s3:29,s4:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:124,s1:143,s2:162,s3:181,s4:200,s5:219,s6:238,s7:257,s8:276,s9:295,s10:314,s11:333,s12:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:85,s1:65,s2:45,s3:25,s4:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:125,s1:145,s2:165,s3:185,s4:205,s5:225,s6:245,s7:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[105]} run data modify entity @s data.gomoku.win append value 105
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:85,s1:65,s2:45,s3:25,s4:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:125,s1:145,s2:165,s3:185,s4:205,s5:225,s6:245,s7:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:123,s1:141,s2:159,s3:177,s4:195,s5:213,s6:231,s7:249,s8:267,s9:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:87,s1:69,s2:51,s3:33,s4:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[105]} run data modify entity @s data.gomoku.win append value 105
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:123,s1:141,s2:159,s3:177,s4:195,s5:213,s6:231,s7:249,s8:267,s9:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:87,s1:69,s2:51,s3:33,s4:15}
