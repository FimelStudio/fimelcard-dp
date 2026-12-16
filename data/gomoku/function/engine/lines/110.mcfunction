execute unless score #b110 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:109,s1:108,s2:107,s3:106,s4:105,s5:104,s6:103,s7:102,s8:101,s9:100,s10:99,s11:98,s12:97,s13:96,s14:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:111,s1:112,s2:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[110]} run data modify entity @s data.gomoku.win append value 110
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:109,s1:108,s2:107,s3:106,s4:105,s5:104,s6:103,s7:102,s8:101,s9:100,s10:99,s11:98,s12:97,s13:96,s14:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:111,s1:112,s2:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:91,s1:72,s2:53,s3:34,s4:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:129,s1:148,s2:167,s3:186,s4:205,s5:224,s6:243,s7:262,s8:281,s9:300,s10:319,s11:338,s12:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[110]} run data modify entity @s data.gomoku.win append value 110
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:91,s1:72,s2:53,s3:34,s4:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:129,s1:148,s2:167,s3:186,s4:205,s5:224,s6:243,s7:262,s8:281,s9:300,s10:319,s11:338,s12:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:90,s1:70,s2:50,s3:30,s4:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:130,s1:150,s2:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[110]} run data modify entity @s data.gomoku.win append value 110
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:90,s1:70,s2:50,s3:30,s4:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:130,s1:150,s2:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:128,s1:146,s2:164,s3:182,s4:200,s5:218,s6:236,s7:254,s8:272,s9:290,s10:308,s11:326,s12:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:92,s1:74,s2:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[110]} run data modify entity @s data.gomoku.win append value 110
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:128,s1:146,s2:164,s3:182,s4:200,s5:218,s6:236,s7:254,s8:272,s9:290,s10:308,s11:326,s12:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:92,s1:74,s2:56}
