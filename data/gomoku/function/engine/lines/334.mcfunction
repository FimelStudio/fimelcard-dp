execute unless score #b334 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:333,s1:332,s2:331,s3:330,s4:329,s5:328,s6:327,s7:326,s8:325,s9:324,s10:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:335,s1:336,s2:337,s3:338,s4:339,s5:340,s6:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[334]} run data modify entity @s data.gomoku.win append value 334
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:333,s1:332,s2:331,s3:330,s4:329,s5:328,s6:327,s7:326,s8:325,s9:324,s10:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:335,s1:336,s2:337,s3:338,s4:339,s5:340,s6:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:315,s1:296,s2:277,s3:258,s4:239,s5:220,s6:201,s7:182,s8:163,s9:144,s10:125,s11:106,s12:87,s13:68,s14:49,s15:30,s16:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[334]} run data modify entity @s data.gomoku.win append value 334
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:315,s1:296,s2:277,s3:258,s4:239,s5:220,s6:201,s7:182,s8:163,s9:144,s10:125,s11:106,s12:87,s13:68,s14:49,s15:30,s16:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:314,s1:294,s2:274,s3:254,s4:234,s5:214,s6:194,s7:174,s8:154,s9:134,s10:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[334]} run data modify entity @s data.gomoku.win append value 334
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:314,s1:294,s2:274,s3:254,s4:234,s5:214,s6:194,s7:174,s8:154,s9:134,s10:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:316,s1:298,s2:280,s3:262,s4:244,s5:226,s6:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[334]} run data modify entity @s data.gomoku.win append value 334
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:352}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:316,s1:298,s2:280,s3:262,s4:244,s5:226,s6:208}
