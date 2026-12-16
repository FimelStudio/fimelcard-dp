execute unless score #b127 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:126,s1:125,s2:124,s3:123,s4:122,s5:121,s6:120,s7:119,s8:118,s9:117,s10:116,s11:115,s12:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:128,s1:129,s2:130,s3:131,s4:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[127]} run data modify entity @s data.gomoku.win append value 127
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:126,s1:125,s2:124,s3:123,s4:122,s5:121,s6:120,s7:119,s8:118,s9:117,s10:116,s11:115,s12:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:128,s1:129,s2:130,s3:131,s4:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:108,s1:89,s2:70,s3:51,s4:32,s5:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:146,s1:165,s2:184,s3:203,s4:222,s5:241,s6:260,s7:279,s8:298,s9:317,s10:336,s11:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[127]} run data modify entity @s data.gomoku.win append value 127
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:108,s1:89,s2:70,s3:51,s4:32,s5:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:146,s1:165,s2:184,s3:203,s4:222,s5:241,s6:260,s7:279,s8:298,s9:317,s10:336,s11:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:107,s1:87,s2:67,s3:47,s4:27,s5:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:147,s1:167,s2:187,s3:207,s4:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[127]} run data modify entity @s data.gomoku.win append value 127
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:107,s1:87,s2:67,s3:47,s4:27,s5:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:147,s1:167,s2:187,s3:207,s4:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:145,s1:163,s2:181,s3:199,s4:217,s5:235,s6:253,s7:271,s8:289,s9:307,s10:325,s11:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:109,s1:91,s2:73,s3:55,s4:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[127]} run data modify entity @s data.gomoku.win append value 127
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:145,s1:163,s2:181,s3:199,s4:217,s5:235,s6:253,s7:271,s8:289,s9:307,s10:325,s11:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:109,s1:91,s2:73,s3:55,s4:37}
