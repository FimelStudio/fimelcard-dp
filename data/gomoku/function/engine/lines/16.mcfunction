execute unless score #b16 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:15,s1:14,s2:13,s3:12,s4:11,s5:10,s6:9,s7:8,s8:7,s9:6,s10:5,s11:4,s12:3,s13:2,s14:1,s15:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:17,s1:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[16]} run data modify entity @s data.gomoku.win append value 16
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:15,s1:14,s2:13,s3:12,s4:11,s5:10,s6:9,s7:8,s8:7,s9:6,s10:5,s11:4,s12:3,s13:2,s14:1,s15:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:17,s1:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:35,s1:54,s2:73,s3:92,s4:111,s5:130,s6:149,s7:168,s8:187,s9:206,s10:225,s11:244,s12:263,s13:282,s14:301,s15:320,s16:339,s17:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[16]} run data modify entity @s data.gomoku.win append value 16
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:35,s1:54,s2:73,s3:92,s4:111,s5:130,s6:149,s7:168,s8:187,s9:206,s10:225,s11:244,s12:263,s13:282,s14:301,s15:320,s16:339,s17:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:36,s1:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[16]} run data modify entity @s data.gomoku.win append value 16
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:36,s1:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:34,s1:52,s2:70,s3:88,s4:106,s5:124,s6:142,s7:160,s8:178,s9:196,s10:214,s11:232,s12:250,s13:268,s14:286,s15:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[16]} run data modify entity @s data.gomoku.win append value 16
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:34,s1:52,s2:70,s3:88,s4:106,s5:124,s6:142,s7:160,s8:178,s9:196,s10:214,s11:232,s12:250,s13:268,s14:286,s15:304}
