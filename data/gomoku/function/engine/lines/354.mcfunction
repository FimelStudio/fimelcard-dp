execute unless score #b354 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:353,s1:352,s2:351,s3:350,s4:349,s5:348,s6:347,s7:346,s8:345,s9:344,s10:343,s11:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:355,s1:356,s2:357,s3:358,s4:359,s5:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[354]} run data modify entity @s data.gomoku.win append value 354
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:353,s1:352,s2:351,s3:350,s4:349,s5:348,s6:347,s7:346,s8:345,s9:344,s10:343,s11:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:355,s1:356,s2:357,s3:358,s4:359,s5:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:335,s1:316,s2:297,s3:278,s4:259,s5:240,s6:221,s7:202,s8:183,s9:164,s10:145,s11:126,s12:107,s13:88,s14:69,s15:50,s16:31,s17:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[354]} run data modify entity @s data.gomoku.win append value 354
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:335,s1:316,s2:297,s3:278,s4:259,s5:240,s6:221,s7:202,s8:183,s9:164,s10:145,s11:126,s12:107,s13:88,s14:69,s15:50,s16:31,s17:12}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:334,s1:314,s2:294,s3:274,s4:254,s5:234,s6:214,s7:194,s8:174,s9:154,s10:134,s11:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[354]} run data modify entity @s data.gomoku.win append value 354
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:334,s1:314,s2:294,s3:274,s4:254,s5:234,s6:214,s7:194,s8:174,s9:154,s10:134,s11:114}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:336,s1:318,s2:300,s3:282,s4:264,s5:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[354]} run data modify entity @s data.gomoku.win append value 354
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:336,s1:318,s2:300,s3:282,s4:264,s5:246}
