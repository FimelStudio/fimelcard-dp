execute unless score #b222 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:221,s1:220,s2:219,s3:218,s4:217,s5:216,s6:215,s7:214,s8:213,s9:212,s10:211,s11:210,s12:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:223,s1:224,s2:225,s3:226,s4:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[222]} run data modify entity @s data.gomoku.win append value 222
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:221,s1:220,s2:219,s3:218,s4:217,s5:216,s6:215,s7:214,s8:213,s9:212,s10:211,s11:210,s12:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:223,s1:224,s2:225,s3:226,s4:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:203,s1:184,s2:165,s3:146,s4:127,s5:108,s6:89,s7:70,s8:51,s9:32,s10:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:241,s1:260,s2:279,s3:298,s4:317,s5:336,s6:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[222]} run data modify entity @s data.gomoku.win append value 222
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:203,s1:184,s2:165,s3:146,s4:127,s5:108,s6:89,s7:70,s8:51,s9:32,s10:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:241,s1:260,s2:279,s3:298,s4:317,s5:336,s6:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:202,s1:182,s2:162,s3:142,s4:122,s5:102,s6:82,s7:62,s8:42,s9:22,s10:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:242,s1:262,s2:282,s3:302,s4:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[222]} run data modify entity @s data.gomoku.win append value 222
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:202,s1:182,s2:162,s3:142,s4:122,s5:102,s6:82,s7:62,s8:42,s9:22,s10:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:242,s1:262,s2:282,s3:302,s4:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:240,s1:258,s2:276,s3:294,s4:312,s5:330,s6:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:204,s1:186,s2:168,s3:150,s4:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[222]} run data modify entity @s data.gomoku.win append value 222
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:240,s1:258,s2:276,s3:294,s4:312,s5:330,s6:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:204,s1:186,s2:168,s3:150,s4:132}
