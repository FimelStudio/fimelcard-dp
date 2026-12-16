execute unless score #b135 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:134,s1:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:136,s1:137,s2:138,s3:139,s4:140,s5:141,s6:142,s7:143,s8:144,s9:145,s10:146,s11:147,s12:148,s13:149,s14:150,s15:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[135]} run data modify entity @s data.gomoku.win append value 135
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:134,s1:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:136,s1:137,s2:138,s3:139,s4:140,s5:141,s6:142,s7:143,s8:144,s9:145,s10:146,s11:147,s12:148,s13:149,s14:150,s15:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:116,s1:97,s2:78,s3:59,s4:40,s5:21,s6:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:154,s1:173,s2:192,s3:211,s4:230,s5:249,s6:268,s7:287,s8:306,s9:325,s10:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[135]} run data modify entity @s data.gomoku.win append value 135
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:116,s1:97,s2:78,s3:59,s4:40,s5:21,s6:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:154,s1:173,s2:192,s3:211,s4:230,s5:249,s6:268,s7:287,s8:306,s9:325,s10:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:115,s1:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:155,s1:175,s2:195,s3:215,s4:235,s5:255,s6:275,s7:295,s8:315,s9:335,s10:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[135]} run data modify entity @s data.gomoku.win append value 135
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:115,s1:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:155,s1:175,s2:195,s3:215,s4:235,s5:255,s6:275,s7:295,s8:315,s9:335,s10:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:153,s1:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:117,s1:99,s2:81,s3:63,s4:45,s5:27,s6:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[135]} run data modify entity @s data.gomoku.win append value 135
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:153,s1:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:117,s1:99,s2:81,s3:63,s4:45,s5:27,s6:9}
