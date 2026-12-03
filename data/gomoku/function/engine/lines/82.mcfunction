execute unless score #b82 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:81,s1:80,s2:79,s3:78,s4:77,s5:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:83,s1:84,s2:85,s3:86,s4:87,s5:88,s6:89,s7:90,s8:91,s9:92,s10:93,s11:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[82]} run data modify entity @s data.gomoku.win append value 82
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:81,s1:80,s2:79,s3:78,s4:77,s5:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:83,s1:84,s2:85,s3:86,s4:87,s5:88,s6:89,s7:90,s8:91,s9:92,s10:93,s11:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:63,s1:44,s2:25,s3:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:101,s1:120,s2:139,s3:158,s4:177,s5:196,s6:215,s7:234,s8:253,s9:272,s10:291,s11:310,s12:329,s13:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[82]} run data modify entity @s data.gomoku.win append value 82
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:63,s1:44,s2:25,s3:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:101,s1:120,s2:139,s3:158,s4:177,s5:196,s6:215,s7:234,s8:253,s9:272,s10:291,s11:310,s12:329,s13:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:62,s1:42,s2:22,s3:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:102,s1:122,s2:142,s3:162,s4:182,s5:202,s6:222,s7:242,s8:262,s9:282,s10:302,s11:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[82]} run data modify entity @s data.gomoku.win append value 82
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:62,s1:42,s2:22,s3:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:102,s1:122,s2:142,s3:162,s4:182,s5:202,s6:222,s7:242,s8:262,s9:282,s10:302,s11:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:100,s1:118,s2:136,s3:154,s4:172,s5:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:64,s1:46,s2:28,s3:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[82]} run data modify entity @s data.gomoku.win append value 82
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:100,s1:118,s2:136,s3:154,s4:172,s5:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:64,s1:46,s2:28,s3:10}
