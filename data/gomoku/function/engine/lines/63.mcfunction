execute unless score #b63 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:62,s1:61,s2:60,s3:59,s4:58,s5:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:64,s1:65,s2:66,s3:67,s4:68,s5:69,s6:70,s7:71,s8:72,s9:73,s10:74,s11:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[63]} run data modify entity @s data.gomoku.win append value 63
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:62,s1:61,s2:60,s3:59,s4:58,s5:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:64,s1:65,s2:66,s3:67,s4:68,s5:69,s6:70,s7:71,s8:72,s9:73,s10:74,s11:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:44,s1:25,s2:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:82,s1:101,s2:120,s3:139,s4:158,s5:177,s6:196,s7:215,s8:234,s9:253,s10:272,s11:291,s12:310,s13:329,s14:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[63]} run data modify entity @s data.gomoku.win append value 63
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:44,s1:25,s2:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:82,s1:101,s2:120,s3:139,s4:158,s5:177,s6:196,s7:215,s8:234,s9:253,s10:272,s11:291,s12:310,s13:329,s14:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:43,s1:23,s2:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:83,s1:103,s2:123,s3:143,s4:163,s5:183,s6:203,s7:223,s8:243,s9:263,s10:283,s11:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[63]} run data modify entity @s data.gomoku.win append value 63
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:43,s1:23,s2:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:83,s1:103,s2:123,s3:143,s4:163,s5:183,s6:203,s7:223,s8:243,s9:263,s10:283,s11:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:81,s1:99,s2:117,s3:135,s4:153,s5:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:45,s1:27,s2:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[63]} run data modify entity @s data.gomoku.win append value 63
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:81,s1:99,s2:117,s3:135,s4:153,s5:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:45,s1:27,s2:9}
