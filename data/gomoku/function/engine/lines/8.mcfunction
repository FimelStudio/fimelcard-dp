execute unless score #b8 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:7,s1:6,s2:5,s3:4,s4:3,s5:2,s6:1,s7:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:9,s1:10,s2:11,s3:12,s4:13,s5:14,s6:15,s7:16,s8:17,s9:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[8]} run data modify entity @s data.gomoku.win append value 8
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:7,s1:6,s2:5,s3:4,s4:3,s5:2,s6:1,s7:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:9,s1:10,s2:11,s3:12,s4:13,s5:14,s6:15,s7:16,s8:17,s9:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:27,s1:46,s2:65,s3:84,s4:103,s5:122,s6:141,s7:160,s8:179,s9:198,s10:217,s11:236,s12:255,s13:274,s14:293,s15:312,s16:331,s17:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[8]} run data modify entity @s data.gomoku.win append value 8
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:27,s1:46,s2:65,s3:84,s4:103,s5:122,s6:141,s7:160,s8:179,s9:198,s10:217,s11:236,s12:255,s13:274,s14:293,s15:312,s16:331,s17:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:28,s1:48,s2:68,s3:88,s4:108,s5:128,s6:148,s7:168,s8:188,s9:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[8]} run data modify entity @s data.gomoku.win append value 8
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:28,s1:48,s2:68,s3:88,s4:108,s5:128,s6:148,s7:168,s8:188,s9:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:26,s1:44,s2:62,s3:80,s4:98,s5:116,s6:134,s7:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[8]} run data modify entity @s data.gomoku.win append value 8
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:26,s1:44,s2:62,s3:80,s4:98,s5:116,s6:134,s7:152}
