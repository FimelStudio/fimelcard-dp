execute unless score #b3 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:2,s1:1,s2:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:4,s1:5,s2:6,s3:7,s4:8,s5:9,s6:10,s7:11,s8:12,s9:13,s10:14,s11:15,s12:16,s13:17,s14:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[3]} run data modify entity @s data.gomoku.win append value 3
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:2,s1:1,s2:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:4,s1:5,s2:6,s3:7,s4:8,s5:9,s6:10,s7:11,s8:12,s9:13,s10:14,s11:15,s12:16,s13:17,s14:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:22,s1:41,s2:60,s3:79,s4:98,s5:117,s6:136,s7:155,s8:174,s9:193,s10:212,s11:231,s12:250,s13:269,s14:288,s15:307,s16:326,s17:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[3]} run data modify entity @s data.gomoku.win append value 3
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:22,s1:41,s2:60,s3:79,s4:98,s5:117,s6:136,s7:155,s8:174,s9:193,s10:212,s11:231,s12:250,s13:269,s14:288,s15:307,s16:326,s17:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:23,s1:43,s2:63,s3:83,s4:103,s5:123,s6:143,s7:163,s8:183,s9:203,s10:223,s11:243,s12:263,s13:283,s14:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[3]} run data modify entity @s data.gomoku.win append value 3
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:23,s1:43,s2:63,s3:83,s4:103,s5:123,s6:143,s7:163,s8:183,s9:203,s10:223,s11:243,s12:263,s13:283,s14:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:21,s1:39,s2:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[3]} run data modify entity @s data.gomoku.win append value 3
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:21,s1:39,s2:57}
