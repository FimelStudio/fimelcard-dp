execute unless score #b74 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:73,s1:72,s2:71,s3:70,s4:69,s5:68,s6:67,s7:66,s8:65,s9:64,s10:63,s11:62,s12:61,s13:60,s14:59,s15:58,s16:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[74]} run data modify entity @s data.gomoku.win append value 74
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:73,s1:72,s2:71,s3:70,s4:69,s5:68,s6:67,s7:66,s8:65,s9:64,s10:63,s11:62,s12:61,s13:60,s14:59,s15:58,s16:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:55,s1:36,s2:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:93,s1:112,s2:131,s3:150,s4:169,s5:188,s6:207,s7:226,s8:245,s9:264,s10:283,s11:302,s12:321,s13:340,s14:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[74]} run data modify entity @s data.gomoku.win append value 74
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:55,s1:36,s2:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:93,s1:112,s2:131,s3:150,s4:169,s5:188,s6:207,s7:226,s8:245,s9:264,s10:283,s11:302,s12:321,s13:340,s14:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:54,s1:34,s2:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[74]} run data modify entity @s data.gomoku.win append value 74
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:54,s1:34,s2:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:92,s1:110,s2:128,s3:146,s4:164,s5:182,s6:200,s7:218,s8:236,s9:254,s10:272,s11:290,s12:308,s13:326,s14:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[74]} run data modify entity @s data.gomoku.win append value 74
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:92,s1:110,s2:128,s3:146,s4:164,s5:182,s6:200,s7:218,s8:236,s9:254,s10:272,s11:290,s12:308,s13:326,s14:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:56}
