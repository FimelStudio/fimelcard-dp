execute unless score #b10 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:9,s1:8,s2:7,s3:6,s4:5,s5:4,s6:3,s7:2,s8:1,s9:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:11,s1:12,s2:13,s3:14,s4:15,s5:16,s6:17,s7:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[10]} run data modify entity @s data.gomoku.win append value 10
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:9,s1:8,s2:7,s3:6,s4:5,s5:4,s6:3,s7:2,s8:1,s9:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:11,s1:12,s2:13,s3:14,s4:15,s5:16,s6:17,s7:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:29,s1:48,s2:67,s3:86,s4:105,s5:124,s6:143,s7:162,s8:181,s9:200,s10:219,s11:238,s12:257,s13:276,s14:295,s15:314,s16:333,s17:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[10]} run data modify entity @s data.gomoku.win append value 10
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:29,s1:48,s2:67,s3:86,s4:105,s5:124,s6:143,s7:162,s8:181,s9:200,s10:219,s11:238,s12:257,s13:276,s14:295,s15:314,s16:333,s17:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:30,s1:50,s2:70,s3:90,s4:110,s5:130,s6:150,s7:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[10]} run data modify entity @s data.gomoku.win append value 10
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:30,s1:50,s2:70,s3:90,s4:110,s5:130,s6:150,s7:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:28,s1:46,s2:64,s3:82,s4:100,s5:118,s6:136,s7:154,s8:172,s9:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[10]} run data modify entity @s data.gomoku.win append value 10
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:28,s1:46,s2:64,s3:82,s4:100,s5:118,s6:136,s7:154,s8:172,s9:190}
