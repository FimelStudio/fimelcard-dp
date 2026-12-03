execute unless score #b129 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:128,s1:127,s2:126,s3:125,s4:124,s5:123,s6:122,s7:121,s8:120,s9:119,s10:118,s11:117,s12:116,s13:115,s14:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:130,s1:131,s2:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[129]} run data modify entity @s data.gomoku.win append value 129
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:128,s1:127,s2:126,s3:125,s4:124,s5:123,s6:122,s7:121,s8:120,s9:119,s10:118,s11:117,s12:116,s13:115,s14:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:130,s1:131,s2:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:110,s1:91,s2:72,s3:53,s4:34,s5:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:148,s1:167,s2:186,s3:205,s4:224,s5:243,s6:262,s7:281,s8:300,s9:319,s10:338,s11:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[129]} run data modify entity @s data.gomoku.win append value 129
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:110,s1:91,s2:72,s3:53,s4:34,s5:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:148,s1:167,s2:186,s3:205,s4:224,s5:243,s6:262,s7:281,s8:300,s9:319,s10:338,s11:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:109,s1:89,s2:69,s3:49,s4:29,s5:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:149,s1:169,s2:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[129]} run data modify entity @s data.gomoku.win append value 129
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:109,s1:89,s2:69,s3:49,s4:29,s5:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:149,s1:169,s2:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:147,s1:165,s2:183,s3:201,s4:219,s5:237,s6:255,s7:273,s8:291,s9:309,s10:327,s11:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:111,s1:93,s2:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[129]} run data modify entity @s data.gomoku.win append value 129
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:147,s1:165,s2:183,s3:201,s4:219,s5:237,s6:255,s7:273,s8:291,s9:309,s10:327,s11:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:111,s1:93,s2:75}
