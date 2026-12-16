execute unless score #b116 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:115,s1:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:117,s1:118,s2:119,s3:120,s4:121,s5:122,s6:123,s7:124,s8:125,s9:126,s10:127,s11:128,s12:129,s13:130,s14:131,s15:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[116]} run data modify entity @s data.gomoku.win append value 116
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:115,s1:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:117,s1:118,s2:119,s3:120,s4:121,s5:122,s6:123,s7:124,s8:125,s9:126,s10:127,s11:128,s12:129,s13:130,s14:131,s15:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:97,s1:78,s2:59,s3:40,s4:21,s5:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:135,s1:154,s2:173,s3:192,s4:211,s5:230,s6:249,s7:268,s8:287,s9:306,s10:325,s11:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[116]} run data modify entity @s data.gomoku.win append value 116
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:97,s1:78,s2:59,s3:40,s4:21,s5:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:135,s1:154,s2:173,s3:192,s4:211,s5:230,s6:249,s7:268,s8:287,s9:306,s10:325,s11:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:96,s1:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:136,s1:156,s2:176,s3:196,s4:216,s5:236,s6:256,s7:276,s8:296,s9:316,s10:336,s11:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[116]} run data modify entity @s data.gomoku.win append value 116
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:96,s1:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:136,s1:156,s2:176,s3:196,s4:216,s5:236,s6:256,s7:276,s8:296,s9:316,s10:336,s11:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:134,s1:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:98,s1:80,s2:62,s3:44,s4:26,s5:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[116]} run data modify entity @s data.gomoku.win append value 116
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:134,s1:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:98,s1:80,s2:62,s3:44,s4:26,s5:8}
