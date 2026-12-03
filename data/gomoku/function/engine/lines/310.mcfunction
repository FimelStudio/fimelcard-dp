execute unless score #b310 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:309,s1:308,s2:307,s3:306,s4:305,s5:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:311,s1:312,s2:313,s3:314,s4:315,s5:316,s6:317,s7:318,s8:319,s9:320,s10:321,s11:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[310]} run data modify entity @s data.gomoku.win append value 310
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:309,s1:308,s2:307,s3:306,s4:305,s5:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:311,s1:312,s2:313,s3:314,s4:315,s5:316,s6:317,s7:318,s8:319,s9:320,s10:321,s11:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:291,s1:272,s2:253,s3:234,s4:215,s5:196,s6:177,s7:158,s8:139,s9:120,s10:101,s11:82,s12:63,s13:44,s14:25,s15:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:329,s1:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[310]} run data modify entity @s data.gomoku.win append value 310
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:291,s1:272,s2:253,s3:234,s4:215,s5:196,s6:177,s7:158,s8:139,s9:120,s10:101,s11:82,s12:63,s13:44,s14:25,s15:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:329,s1:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:290,s1:270,s2:250,s3:230,s4:210,s5:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:330,s1:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[310]} run data modify entity @s data.gomoku.win append value 310
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:290,s1:270,s2:250,s3:230,s4:210,s5:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:330,s1:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:328,s1:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:292,s1:274,s2:256,s3:238,s4:220,s5:202,s6:184,s7:166,s8:148,s9:130,s10:112,s11:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[310]} run data modify entity @s data.gomoku.win append value 310
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:328,s1:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:292,s1:274,s2:256,s3:238,s4:220,s5:202,s6:184,s7:166,s8:148,s9:130,s10:112,s11:94}
