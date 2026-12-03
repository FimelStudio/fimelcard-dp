execute unless score #b325 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:324,s1:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:326,s1:327,s2:328,s3:329,s4:330,s5:331,s6:332,s7:333,s8:334,s9:335,s10:336,s11:337,s12:338,s13:339,s14:340,s15:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[325]} run data modify entity @s data.gomoku.win append value 325
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:324,s1:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:326,s1:327,s2:328,s3:329,s4:330,s5:331,s6:332,s7:333,s8:334,s9:335,s10:336,s11:337,s12:338,s13:339,s14:340,s15:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:306,s1:287,s2:268,s3:249,s4:230,s5:211,s6:192,s7:173,s8:154,s9:135,s10:116,s11:97,s12:78,s13:59,s14:40,s15:21,s16:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[325]} run data modify entity @s data.gomoku.win append value 325
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:306,s1:287,s2:268,s3:249,s4:230,s5:211,s6:192,s7:173,s8:154,s9:135,s10:116,s11:97,s12:78,s13:59,s14:40,s15:21,s16:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:305,s1:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[325]} run data modify entity @s data.gomoku.win append value 325
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:305,s1:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:307,s1:289,s2:271,s3:253,s4:235,s5:217,s6:199,s7:181,s8:163,s9:145,s10:127,s11:109,s12:91,s13:73,s14:55,s15:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[325]} run data modify entity @s data.gomoku.win append value 325
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:307,s1:289,s2:271,s3:253,s4:235,s5:217,s6:199,s7:181,s8:163,s9:145,s10:127,s11:109,s12:91,s13:73,s14:55,s15:37}
