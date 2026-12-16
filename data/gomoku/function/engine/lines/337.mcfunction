execute unless score #b337 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:336,s1:335,s2:334,s3:333,s4:332,s5:331,s6:330,s7:329,s8:328,s9:327,s10:326,s11:325,s12:324,s13:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:338,s1:339,s2:340,s3:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[337]} run data modify entity @s data.gomoku.win append value 337
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:336,s1:335,s2:334,s3:333,s4:332,s5:331,s6:330,s7:329,s8:328,s9:327,s10:326,s11:325,s12:324,s13:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:338,s1:339,s2:340,s3:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:318,s1:299,s2:280,s3:261,s4:242,s5:223,s6:204,s7:185,s8:166,s9:147,s10:128,s11:109,s12:90,s13:71,s14:52,s15:33,s16:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[337]} run data modify entity @s data.gomoku.win append value 337
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:318,s1:299,s2:280,s3:261,s4:242,s5:223,s6:204,s7:185,s8:166,s9:147,s10:128,s11:109,s12:90,s13:71,s14:52,s15:33,s16:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:317,s1:297,s2:277,s3:257,s4:237,s5:217,s6:197,s7:177,s8:157,s9:137,s10:117,s11:97,s12:77,s13:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[337]} run data modify entity @s data.gomoku.win append value 337
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:317,s1:297,s2:277,s3:257,s4:237,s5:217,s6:197,s7:177,s8:157,s9:137,s10:117,s11:97,s12:77,s13:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:355}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:319,s1:301,s2:283,s3:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[337]} run data modify entity @s data.gomoku.win append value 337
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:355}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:319,s1:301,s2:283,s3:265}
