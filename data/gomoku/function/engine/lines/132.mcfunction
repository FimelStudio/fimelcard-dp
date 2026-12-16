execute unless score #b132 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:131,s1:130,s2:129,s3:128,s4:127,s5:126,s6:125,s7:124,s8:123,s9:122,s10:121,s11:120,s12:119,s13:118,s14:117,s15:116,s16:115,s17:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[132]} run data modify entity @s data.gomoku.win append value 132
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:131,s1:130,s2:129,s3:128,s4:127,s5:126,s6:125,s7:124,s8:123,s9:122,s10:121,s11:120,s12:119,s13:118,s14:117,s15:116,s16:115,s17:114}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:113,s1:94,s2:75,s3:56,s4:37,s5:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:151,s1:170,s2:189,s3:208,s4:227,s5:246,s6:265,s7:284,s8:303,s9:322,s10:341,s11:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[132]} run data modify entity @s data.gomoku.win append value 132
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:113,s1:94,s2:75,s3:56,s4:37,s5:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:151,s1:170,s2:189,s3:208,s4:227,s5:246,s6:265,s7:284,s8:303,s9:322,s10:341,s11:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:112,s1:92,s2:72,s3:52,s4:32,s5:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[132]} run data modify entity @s data.gomoku.win append value 132
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:112,s1:92,s2:72,s3:52,s4:32,s5:12}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:150,s1:168,s2:186,s3:204,s4:222,s5:240,s6:258,s7:276,s8:294,s9:312,s10:330,s11:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[132]} run data modify entity @s data.gomoku.win append value 132
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:150,s1:168,s2:186,s3:204,s4:222,s5:240,s6:258,s7:276,s8:294,s9:312,s10:330,s11:348}
