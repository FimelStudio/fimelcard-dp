execute unless score #b324 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:325,s1:326,s2:327,s3:328,s4:329,s5:330,s6:331,s7:332,s8:333,s9:334,s10:335,s11:336,s12:337,s13:338,s14:339,s15:340,s16:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[324]} run data modify entity @s data.gomoku.win append value 324
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:325,s1:326,s2:327,s3:328,s4:329,s5:330,s6:331,s7:332,s8:333,s9:334,s10:335,s11:336,s12:337,s13:338,s14:339,s15:340,s16:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:305,s1:286,s2:267,s3:248,s4:229,s5:210,s6:191,s7:172,s8:153,s9:134,s10:115,s11:96,s12:77,s13:58,s14:39,s15:20,s16:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[324]} run data modify entity @s data.gomoku.win append value 324
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:305,s1:286,s2:267,s3:248,s4:229,s5:210,s6:191,s7:172,s8:153,s9:134,s10:115,s11:96,s12:77,s13:58,s14:39,s15:20,s16:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[324]} run data modify entity @s data.gomoku.win append value 324
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:306,s1:288,s2:270,s3:252,s4:234,s5:216,s6:198,s7:180,s8:162,s9:144,s10:126,s11:108,s12:90,s13:72,s14:54,s15:36,s16:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[324]} run data modify entity @s data.gomoku.win append value 324
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:306,s1:288,s2:270,s3:252,s4:234,s5:216,s6:198,s7:180,s8:162,s9:144,s10:126,s11:108,s12:90,s13:72,s14:54,s15:36,s16:18}
