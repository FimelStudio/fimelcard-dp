execute unless score #b100 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:99,s1:98,s2:97,s3:96,s4:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:101,s1:102,s2:103,s3:104,s4:105,s5:106,s6:107,s7:108,s8:109,s9:110,s10:111,s11:112,s12:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[100]} run data modify entity @s data.gomoku.win append value 100
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:99,s1:98,s2:97,s3:96,s4:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:101,s1:102,s2:103,s3:104,s4:105,s5:106,s6:107,s7:108,s8:109,s9:110,s10:111,s11:112,s12:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:81,s1:62,s2:43,s3:24,s4:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:119,s1:138,s2:157,s3:176,s4:195,s5:214,s6:233,s7:252,s8:271,s9:290,s10:309,s11:328,s12:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[100]} run data modify entity @s data.gomoku.win append value 100
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:81,s1:62,s2:43,s3:24,s4:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:119,s1:138,s2:157,s3:176,s4:195,s5:214,s6:233,s7:252,s8:271,s9:290,s10:309,s11:328,s12:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:80,s1:60,s2:40,s3:20,s4:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:120,s1:140,s2:160,s3:180,s4:200,s5:220,s6:240,s7:260,s8:280,s9:300,s10:320,s11:340,s12:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[100]} run data modify entity @s data.gomoku.win append value 100
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:80,s1:60,s2:40,s3:20,s4:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:120,s1:140,s2:160,s3:180,s4:200,s5:220,s6:240,s7:260,s8:280,s9:300,s10:320,s11:340,s12:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:118,s1:136,s2:154,s3:172,s4:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:82,s1:64,s2:46,s3:28,s4:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[100]} run data modify entity @s data.gomoku.win append value 100
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:118,s1:136,s2:154,s3:172,s4:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:82,s1:64,s2:46,s3:28,s4:10}
