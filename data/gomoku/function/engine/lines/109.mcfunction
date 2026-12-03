execute unless score #b109 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:108,s1:107,s2:106,s3:105,s4:104,s5:103,s6:102,s7:101,s8:100,s9:99,s10:98,s11:97,s12:96,s13:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:110,s1:111,s2:112,s3:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[109]} run data modify entity @s data.gomoku.win append value 109
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:108,s1:107,s2:106,s3:105,s4:104,s5:103,s6:102,s7:101,s8:100,s9:99,s10:98,s11:97,s12:96,s13:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:110,s1:111,s2:112,s3:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:90,s1:71,s2:52,s3:33,s4:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:128,s1:147,s2:166,s3:185,s4:204,s5:223,s6:242,s7:261,s8:280,s9:299,s10:318,s11:337,s12:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[109]} run data modify entity @s data.gomoku.win append value 109
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:90,s1:71,s2:52,s3:33,s4:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:128,s1:147,s2:166,s3:185,s4:204,s5:223,s6:242,s7:261,s8:280,s9:299,s10:318,s11:337,s12:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:89,s1:69,s2:49,s3:29,s4:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:129,s1:149,s2:169,s3:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[109]} run data modify entity @s data.gomoku.win append value 109
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:89,s1:69,s2:49,s3:29,s4:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:129,s1:149,s2:169,s3:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:127,s1:145,s2:163,s3:181,s4:199,s5:217,s6:235,s7:253,s8:271,s9:289,s10:307,s11:325,s12:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:91,s1:73,s2:55,s3:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[109]} run data modify entity @s data.gomoku.win append value 109
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:127,s1:145,s2:163,s3:181,s4:199,s5:217,s6:235,s7:253,s8:271,s9:289,s10:307,s11:325,s12:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:91,s1:73,s2:55,s3:37}
