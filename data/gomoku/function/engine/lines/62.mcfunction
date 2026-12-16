execute unless score #b62 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:61,s1:60,s2:59,s3:58,s4:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:63,s1:64,s2:65,s3:66,s4:67,s5:68,s6:69,s7:70,s8:71,s9:72,s10:73,s11:74,s12:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[62]} run data modify entity @s data.gomoku.win append value 62
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:61,s1:60,s2:59,s3:58,s4:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:63,s1:64,s2:65,s3:66,s4:67,s5:68,s6:69,s7:70,s8:71,s9:72,s10:73,s11:74,s12:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:43,s1:24,s2:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:81,s1:100,s2:119,s3:138,s4:157,s5:176,s6:195,s7:214,s8:233,s9:252,s10:271,s11:290,s12:309,s13:328,s14:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[62]} run data modify entity @s data.gomoku.win append value 62
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:43,s1:24,s2:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:81,s1:100,s2:119,s3:138,s4:157,s5:176,s6:195,s7:214,s8:233,s9:252,s10:271,s11:290,s12:309,s13:328,s14:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:42,s1:22,s2:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:82,s1:102,s2:122,s3:142,s4:162,s5:182,s6:202,s7:222,s8:242,s9:262,s10:282,s11:302,s12:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[62]} run data modify entity @s data.gomoku.win append value 62
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:42,s1:22,s2:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:82,s1:102,s2:122,s3:142,s4:162,s5:182,s6:202,s7:222,s8:242,s9:262,s10:282,s11:302,s12:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:80,s1:98,s2:116,s3:134,s4:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:44,s1:26,s2:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[62]} run data modify entity @s data.gomoku.win append value 62
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:80,s1:98,s2:116,s3:134,s4:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:44,s1:26,s2:8}
