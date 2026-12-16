execute unless score #b56 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:55,s1:54,s2:53,s3:52,s4:51,s5:50,s6:49,s7:48,s8:47,s9:46,s10:45,s11:44,s12:43,s13:42,s14:41,s15:40,s16:39,s17:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[56]} run data modify entity @s data.gomoku.win append value 56
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:55,s1:54,s2:53,s3:52,s4:51,s5:50,s6:49,s7:48,s8:47,s9:46,s10:45,s11:44,s12:43,s13:42,s14:41,s15:40,s16:39,s17:38}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:37,s1:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:75,s1:94,s2:113,s3:132,s4:151,s5:170,s6:189,s7:208,s8:227,s9:246,s10:265,s11:284,s12:303,s13:322,s14:341,s15:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[56]} run data modify entity @s data.gomoku.win append value 56
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:37,s1:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:75,s1:94,s2:113,s3:132,s4:151,s5:170,s6:189,s7:208,s8:227,s9:246,s10:265,s11:284,s12:303,s13:322,s14:341,s15:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:36,s1:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[56]} run data modify entity @s data.gomoku.win append value 56
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:36,s1:16}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:74,s1:92,s2:110,s3:128,s4:146,s5:164,s6:182,s7:200,s8:218,s9:236,s10:254,s11:272,s12:290,s13:308,s14:326,s15:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[56]} run data modify entity @s data.gomoku.win append value 56
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:74,s1:92,s2:110,s3:128,s4:146,s5:164,s6:182,s7:200,s8:218,s9:236,s10:254,s11:272,s12:290,s13:308,s14:326,s15:344}
