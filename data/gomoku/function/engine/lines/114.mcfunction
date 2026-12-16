execute unless score #b114 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:115,s1:116,s2:117,s3:118,s4:119,s5:120,s6:121,s7:122,s8:123,s9:124,s10:125,s11:126,s12:127,s13:128,s14:129,s15:130,s16:131,s17:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[114]} run data modify entity @s data.gomoku.win append value 114
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:115,s1:116,s2:117,s3:118,s4:119,s5:120,s6:121,s7:122,s8:123,s9:124,s10:125,s11:126,s12:127,s13:128,s14:129,s15:130,s16:131,s17:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:95,s1:76,s2:57,s3:38,s4:19,s5:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:133,s1:152,s2:171,s3:190,s4:209,s5:228,s6:247,s7:266,s8:285,s9:304,s10:323,s11:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[114]} run data modify entity @s data.gomoku.win append value 114
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:95,s1:76,s2:57,s3:38,s4:19,s5:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:133,s1:152,s2:171,s3:190,s4:209,s5:228,s6:247,s7:266,s8:285,s9:304,s10:323,s11:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:134,s1:154,s2:174,s3:194,s4:214,s5:234,s6:254,s7:274,s8:294,s9:314,s10:334,s11:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[114]} run data modify entity @s data.gomoku.win append value 114
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:134,s1:154,s2:174,s3:194,s4:214,s5:234,s6:254,s7:274,s8:294,s9:314,s10:334,s11:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:96,s1:78,s2:60,s3:42,s4:24,s5:6}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[114]} run data modify entity @s data.gomoku.win append value 114
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:96,s1:78,s2:60,s3:42,s4:24,s5:6}
