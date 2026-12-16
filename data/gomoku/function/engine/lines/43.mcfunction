execute unless score #b43 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:42,s1:41,s2:40,s3:39,s4:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:44,s1:45,s2:46,s3:47,s4:48,s5:49,s6:50,s7:51,s8:52,s9:53,s10:54,s11:55,s12:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[43]} run data modify entity @s data.gomoku.win append value 43
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:42,s1:41,s2:40,s3:39,s4:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:44,s1:45,s2:46,s3:47,s4:48,s5:49,s6:50,s7:51,s8:52,s9:53,s10:54,s11:55,s12:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:24,s1:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:62,s1:81,s2:100,s3:119,s4:138,s5:157,s6:176,s7:195,s8:214,s9:233,s10:252,s11:271,s12:290,s13:309,s14:328,s15:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[43]} run data modify entity @s data.gomoku.win append value 43
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:24,s1:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:62,s1:81,s2:100,s3:119,s4:138,s5:157,s6:176,s7:195,s8:214,s9:233,s10:252,s11:271,s12:290,s13:309,s14:328,s15:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:23,s1:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:63,s1:83,s2:103,s3:123,s4:143,s5:163,s6:183,s7:203,s8:223,s9:243,s10:263,s11:283,s12:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[43]} run data modify entity @s data.gomoku.win append value 43
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:23,s1:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:63,s1:83,s2:103,s3:123,s4:143,s5:163,s6:183,s7:203,s8:223,s9:243,s10:263,s11:283,s12:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:61,s1:79,s2:97,s3:115,s4:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:25,s1:7}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[43]} run data modify entity @s data.gomoku.win append value 43
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:61,s1:79,s2:97,s3:115,s4:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:25,s1:7}
