execute unless score #b124 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:123,s1:122,s2:121,s3:120,s4:119,s5:118,s6:117,s7:116,s8:115,s9:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:125,s1:126,s2:127,s3:128,s4:129,s5:130,s6:131,s7:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[124]} run data modify entity @s data.gomoku.win append value 124
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:123,s1:122,s2:121,s3:120,s4:119,s5:118,s6:117,s7:116,s8:115,s9:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:125,s1:126,s2:127,s3:128,s4:129,s5:130,s6:131,s7:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:105,s1:86,s2:67,s3:48,s4:29,s5:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:143,s1:162,s2:181,s3:200,s4:219,s5:238,s6:257,s7:276,s8:295,s9:314,s10:333,s11:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[124]} run data modify entity @s data.gomoku.win append value 124
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:105,s1:86,s2:67,s3:48,s4:29,s5:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:143,s1:162,s2:181,s3:200,s4:219,s5:238,s6:257,s7:276,s8:295,s9:314,s10:333,s11:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:104,s1:84,s2:64,s3:44,s4:24,s5:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:144,s1:164,s2:184,s3:204,s4:224,s5:244,s6:264,s7:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[124]} run data modify entity @s data.gomoku.win append value 124
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:104,s1:84,s2:64,s3:44,s4:24,s5:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:144,s1:164,s2:184,s3:204,s4:224,s5:244,s6:264,s7:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:142,s1:160,s2:178,s3:196,s4:214,s5:232,s6:250,s7:268,s8:286,s9:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:106,s1:88,s2:70,s3:52,s4:34,s5:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[124]} run data modify entity @s data.gomoku.win append value 124
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:142,s1:160,s2:178,s3:196,s4:214,s5:232,s6:250,s7:268,s8:286,s9:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:106,s1:88,s2:70,s3:52,s4:34,s5:16}
