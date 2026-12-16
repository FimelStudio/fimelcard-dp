execute unless score #b122 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:121,s1:120,s2:119,s3:118,s4:117,s5:116,s6:115,s7:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:123,s1:124,s2:125,s3:126,s4:127,s5:128,s6:129,s7:130,s8:131,s9:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[122]} run data modify entity @s data.gomoku.win append value 122
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:121,s1:120,s2:119,s3:118,s4:117,s5:116,s6:115,s7:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:123,s1:124,s2:125,s3:126,s4:127,s5:128,s6:129,s7:130,s8:131,s9:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:103,s1:84,s2:65,s3:46,s4:27,s5:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:141,s1:160,s2:179,s3:198,s4:217,s5:236,s6:255,s7:274,s8:293,s9:312,s10:331,s11:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[122]} run data modify entity @s data.gomoku.win append value 122
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:103,s1:84,s2:65,s3:46,s4:27,s5:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:141,s1:160,s2:179,s3:198,s4:217,s5:236,s6:255,s7:274,s8:293,s9:312,s10:331,s11:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:102,s1:82,s2:62,s3:42,s4:22,s5:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:142,s1:162,s2:182,s3:202,s4:222,s5:242,s6:262,s7:282,s8:302,s9:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[122]} run data modify entity @s data.gomoku.win append value 122
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:102,s1:82,s2:62,s3:42,s4:22,s5:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:142,s1:162,s2:182,s3:202,s4:222,s5:242,s6:262,s7:282,s8:302,s9:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:140,s1:158,s2:176,s3:194,s4:212,s5:230,s6:248,s7:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:104,s1:86,s2:68,s3:50,s4:32,s5:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[122]} run data modify entity @s data.gomoku.win append value 122
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:140,s1:158,s2:176,s3:194,s4:212,s5:230,s6:248,s7:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:104,s1:86,s2:68,s3:50,s4:32,s5:14}
