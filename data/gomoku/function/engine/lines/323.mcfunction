execute unless score #b323 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:324,s1:325,s2:326,s3:327,s4:328,s5:329,s6:330,s7:331,s8:332,s9:333,s10:334,s11:335,s12:336,s13:337,s14:338,s15:339,s16:340,s17:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[323]} run data modify entity @s data.gomoku.win append value 323
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:324,s1:325,s2:326,s3:327,s4:328,s5:329,s6:330,s7:331,s8:332,s9:333,s10:334,s11:335,s12:336,s13:337,s14:338,s15:339,s16:340,s17:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:304,s1:285,s2:266,s3:247,s4:228,s5:209,s6:190,s7:171,s8:152,s9:133,s10:114,s11:95,s12:76,s13:57,s14:38,s15:19,s16:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[323]} run data modify entity @s data.gomoku.win append value 323
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:304,s1:285,s2:266,s3:247,s4:228,s5:209,s6:190,s7:171,s8:152,s9:133,s10:114,s11:95,s12:76,s13:57,s14:38,s15:19,s16:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[323]} run data modify entity @s data.gomoku.win append value 323
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:305,s1:287,s2:269,s3:251,s4:233,s5:215,s6:197,s7:179,s8:161,s9:143,s10:125,s11:107,s12:89,s13:71,s14:53,s15:35,s16:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[323]} run data modify entity @s data.gomoku.win append value 323
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:305,s1:287,s2:269,s3:251,s4:233,s5:215,s6:197,s7:179,s8:161,s9:143,s10:125,s11:107,s12:89,s13:71,s14:53,s15:35,s16:17}
