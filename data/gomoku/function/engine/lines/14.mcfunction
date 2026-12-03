execute unless score #b14 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:13,s1:12,s2:11,s3:10,s4:9,s5:8,s6:7,s7:6,s8:5,s9:4,s10:3,s11:2,s12:1,s13:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:15,s1:16,s2:17,s3:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[14]} run data modify entity @s data.gomoku.win append value 14
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:13,s1:12,s2:11,s3:10,s4:9,s5:8,s6:7,s7:6,s8:5,s9:4,s10:3,s11:2,s12:1,s13:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:15,s1:16,s2:17,s3:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:33,s1:52,s2:71,s3:90,s4:109,s5:128,s6:147,s7:166,s8:185,s9:204,s10:223,s11:242,s12:261,s13:280,s14:299,s15:318,s16:337,s17:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[14]} run data modify entity @s data.gomoku.win append value 14
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:33,s1:52,s2:71,s3:90,s4:109,s5:128,s6:147,s7:166,s8:185,s9:204,s10:223,s11:242,s12:261,s13:280,s14:299,s15:318,s16:337,s17:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:34,s1:54,s2:74,s3:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[14]} run data modify entity @s data.gomoku.win append value 14
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:34,s1:54,s2:74,s3:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:32,s1:50,s2:68,s3:86,s4:104,s5:122,s6:140,s7:158,s8:176,s9:194,s10:212,s11:230,s12:248,s13:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[14]} run data modify entity @s data.gomoku.win append value 14
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:32,s1:50,s2:68,s3:86,s4:104,s5:122,s6:140,s7:158,s8:176,s9:194,s10:212,s11:230,s12:248,s13:266}
