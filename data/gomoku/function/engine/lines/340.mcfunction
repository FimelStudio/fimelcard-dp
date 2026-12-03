execute unless score #b340 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:339,s1:338,s2:337,s3:336,s4:335,s5:334,s6:333,s7:332,s8:331,s9:330,s10:329,s11:328,s12:327,s13:326,s14:325,s15:324,s16:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[340]} run data modify entity @s data.gomoku.win append value 340
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:339,s1:338,s2:337,s3:336,s4:335,s5:334,s6:333,s7:332,s8:331,s9:330,s10:329,s11:328,s12:327,s13:326,s14:325,s15:324,s16:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:321,s1:302,s2:283,s3:264,s4:245,s5:226,s6:207,s7:188,s8:169,s9:150,s10:131,s11:112,s12:93,s13:74,s14:55,s15:36,s16:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[340]} run data modify entity @s data.gomoku.win append value 340
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:321,s1:302,s2:283,s3:264,s4:245,s5:226,s6:207,s7:188,s8:169,s9:150,s10:131,s11:112,s12:93,s13:74,s14:55,s15:36,s16:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:320,s1:300,s2:280,s3:260,s4:240,s5:220,s6:200,s7:180,s8:160,s9:140,s10:120,s11:100,s12:80,s13:60,s14:40,s15:20,s16:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[340]} run data modify entity @s data.gomoku.win append value 340
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:320,s1:300,s2:280,s3:260,s4:240,s5:220,s6:200,s7:180,s8:160,s9:140,s10:120,s11:100,s12:80,s13:60,s14:40,s15:20,s16:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:358}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[340]} run data modify entity @s data.gomoku.win append value 340
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:358}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:322}
