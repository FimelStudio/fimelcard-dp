execute unless score #b98 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:97,s1:96,s2:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:99,s1:100,s2:101,s3:102,s4:103,s5:104,s6:105,s7:106,s8:107,s9:108,s10:109,s11:110,s12:111,s13:112,s14:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[98]} run data modify entity @s data.gomoku.win append value 98
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:97,s1:96,s2:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:99,s1:100,s2:101,s3:102,s4:103,s5:104,s6:105,s7:106,s8:107,s9:108,s10:109,s11:110,s12:111,s13:112,s14:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:79,s1:60,s2:41,s3:22,s4:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:117,s1:136,s2:155,s3:174,s4:193,s5:212,s6:231,s7:250,s8:269,s9:288,s10:307,s11:326,s12:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[98]} run data modify entity @s data.gomoku.win append value 98
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:79,s1:60,s2:41,s3:22,s4:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:117,s1:136,s2:155,s3:174,s4:193,s5:212,s6:231,s7:250,s8:269,s9:288,s10:307,s11:326,s12:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:78,s1:58,s2:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:118,s1:138,s2:158,s3:178,s4:198,s5:218,s6:238,s7:258,s8:278,s9:298,s10:318,s11:338,s12:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[98]} run data modify entity @s data.gomoku.win append value 98
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:78,s1:58,s2:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:118,s1:138,s2:158,s3:178,s4:198,s5:218,s6:238,s7:258,s8:278,s9:298,s10:318,s11:338,s12:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:116,s1:134,s2:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:80,s1:62,s2:44,s3:26,s4:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[98]} run data modify entity @s data.gomoku.win append value 98
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:116,s1:134,s2:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:80,s1:62,s2:44,s3:26,s4:8}
