execute unless score #b128 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:127,s1:126,s2:125,s3:124,s4:123,s5:122,s6:121,s7:120,s8:119,s9:118,s10:117,s11:116,s12:115,s13:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:129,s1:130,s2:131,s3:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[128]} run data modify entity @s data.gomoku.win append value 128
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:127,s1:126,s2:125,s3:124,s4:123,s5:122,s6:121,s7:120,s8:119,s9:118,s10:117,s11:116,s12:115,s13:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:129,s1:130,s2:131,s3:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:109,s1:90,s2:71,s3:52,s4:33,s5:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:147,s1:166,s2:185,s3:204,s4:223,s5:242,s6:261,s7:280,s8:299,s9:318,s10:337,s11:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[128]} run data modify entity @s data.gomoku.win append value 128
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:109,s1:90,s2:71,s3:52,s4:33,s5:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:147,s1:166,s2:185,s3:204,s4:223,s5:242,s6:261,s7:280,s8:299,s9:318,s10:337,s11:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:108,s1:88,s2:68,s3:48,s4:28,s5:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:148,s1:168,s2:188,s3:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[128]} run data modify entity @s data.gomoku.win append value 128
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:108,s1:88,s2:68,s3:48,s4:28,s5:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:148,s1:168,s2:188,s3:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:146,s1:164,s2:182,s3:200,s4:218,s5:236,s6:254,s7:272,s8:290,s9:308,s10:326,s11:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:110,s1:92,s2:74,s3:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[128]} run data modify entity @s data.gomoku.win append value 128
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:146,s1:164,s2:182,s3:200,s4:218,s5:236,s6:254,s7:272,s8:290,s9:308,s10:326,s11:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:110,s1:92,s2:74,s3:56}
