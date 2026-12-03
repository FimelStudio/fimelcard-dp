execute unless score #b13 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:12,s1:11,s2:10,s3:9,s4:8,s5:7,s6:6,s7:5,s8:4,s9:3,s10:2,s11:1,s12:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:14,s1:15,s2:16,s3:17,s4:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[13]} run data modify entity @s data.gomoku.win append value 13
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:12,s1:11,s2:10,s3:9,s4:8,s5:7,s6:6,s7:5,s8:4,s9:3,s10:2,s11:1,s12:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:14,s1:15,s2:16,s3:17,s4:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:32,s1:51,s2:70,s3:89,s4:108,s5:127,s6:146,s7:165,s8:184,s9:203,s10:222,s11:241,s12:260,s13:279,s14:298,s15:317,s16:336,s17:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[13]} run data modify entity @s data.gomoku.win append value 13
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:32,s1:51,s2:70,s3:89,s4:108,s5:127,s6:146,s7:165,s8:184,s9:203,s10:222,s11:241,s12:260,s13:279,s14:298,s15:317,s16:336,s17:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:33,s1:53,s2:73,s3:93,s4:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[13]} run data modify entity @s data.gomoku.win append value 13
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:33,s1:53,s2:73,s3:93,s4:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:31,s1:49,s2:67,s3:85,s4:103,s5:121,s6:139,s7:157,s8:175,s9:193,s10:211,s11:229,s12:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[13]} run data modify entity @s data.gomoku.win append value 13
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:31,s1:49,s2:67,s3:85,s4:103,s5:121,s6:139,s7:157,s8:175,s9:193,s10:211,s11:229,s12:247}
