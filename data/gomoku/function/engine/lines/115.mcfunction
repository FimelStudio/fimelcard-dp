execute unless score #b115 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:116,s1:117,s2:118,s3:119,s4:120,s5:121,s6:122,s7:123,s8:124,s9:125,s10:126,s11:127,s12:128,s13:129,s14:130,s15:131,s16:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[115]} run data modify entity @s data.gomoku.win append value 115
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:116,s1:117,s2:118,s3:119,s4:120,s5:121,s6:122,s7:123,s8:124,s9:125,s10:126,s11:127,s12:128,s13:129,s14:130,s15:131,s16:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:96,s1:77,s2:58,s3:39,s4:20,s5:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:134,s1:153,s2:172,s3:191,s4:210,s5:229,s6:248,s7:267,s8:286,s9:305,s10:324,s11:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[115]} run data modify entity @s data.gomoku.win append value 115
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:96,s1:77,s2:58,s3:39,s4:20,s5:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:134,s1:153,s2:172,s3:191,s4:210,s5:229,s6:248,s7:267,s8:286,s9:305,s10:324,s11:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:135,s1:155,s2:175,s3:195,s4:215,s5:235,s6:255,s7:275,s8:295,s9:315,s10:335,s11:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[115]} run data modify entity @s data.gomoku.win append value 115
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:135,s1:155,s2:175,s3:195,s4:215,s5:235,s6:255,s7:275,s8:295,s9:315,s10:335,s11:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:97,s1:79,s2:61,s3:43,s4:25,s5:7}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[115]} run data modify entity @s data.gomoku.win append value 115
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:97,s1:79,s2:61,s3:43,s4:25,s5:7}
