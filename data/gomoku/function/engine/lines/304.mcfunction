execute unless score #b304 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:305,s1:306,s2:307,s3:308,s4:309,s5:310,s6:311,s7:312,s8:313,s9:314,s10:315,s11:316,s12:317,s13:318,s14:319,s15:320,s16:321,s17:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[304]} run data modify entity @s data.gomoku.win append value 304
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:305,s1:306,s2:307,s3:308,s4:309,s5:310,s6:311,s7:312,s8:313,s9:314,s10:315,s11:316,s12:317,s13:318,s14:319,s15:320,s16:321,s17:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:285,s1:266,s2:247,s3:228,s4:209,s5:190,s6:171,s7:152,s8:133,s9:114,s10:95,s11:76,s12:57,s13:38,s14:19,s15:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:323,s1:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[304]} run data modify entity @s data.gomoku.win append value 304
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:285,s1:266,s2:247,s3:228,s4:209,s5:190,s6:171,s7:152,s8:133,s9:114,s10:95,s11:76,s12:57,s13:38,s14:19,s15:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:323,s1:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:324,s1:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[304]} run data modify entity @s data.gomoku.win append value 304
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:324,s1:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:286,s1:268,s2:250,s3:232,s4:214,s5:196,s6:178,s7:160,s8:142,s9:124,s10:106,s11:88,s12:70,s13:52,s14:34,s15:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[304]} run data modify entity @s data.gomoku.win append value 304
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:286,s1:268,s2:250,s3:232,s4:214,s5:196,s6:178,s7:160,s8:142,s9:124,s10:106,s11:88,s12:70,s13:52,s14:34,s15:16}
