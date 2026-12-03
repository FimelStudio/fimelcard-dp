execute unless score #b335 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:334,s1:333,s2:332,s3:331,s4:330,s5:329,s6:328,s7:327,s8:326,s9:325,s10:324,s11:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:336,s1:337,s2:338,s3:339,s4:340,s5:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[335]} run data modify entity @s data.gomoku.win append value 335
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:334,s1:333,s2:332,s3:331,s4:330,s5:329,s6:328,s7:327,s8:326,s9:325,s10:324,s11:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:336,s1:337,s2:338,s3:339,s4:340,s5:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:316,s1:297,s2:278,s3:259,s4:240,s5:221,s6:202,s7:183,s8:164,s9:145,s10:126,s11:107,s12:88,s13:69,s14:50,s15:31,s16:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[335]} run data modify entity @s data.gomoku.win append value 335
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:316,s1:297,s2:278,s3:259,s4:240,s5:221,s6:202,s7:183,s8:164,s9:145,s10:126,s11:107,s12:88,s13:69,s14:50,s15:31,s16:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:315,s1:295,s2:275,s3:255,s4:235,s5:215,s6:195,s7:175,s8:155,s9:135,s10:115,s11:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[335]} run data modify entity @s data.gomoku.win append value 335
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:315,s1:295,s2:275,s3:255,s4:235,s5:215,s6:195,s7:175,s8:155,s9:135,s10:115,s11:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:353}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:317,s1:299,s2:281,s3:263,s4:245,s5:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[335]} run data modify entity @s data.gomoku.win append value 335
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:353}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:317,s1:299,s2:281,s3:263,s4:245,s5:227}
