execute unless score #b329 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:328,s1:327,s2:326,s3:325,s4:324,s5:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:330,s1:331,s2:332,s3:333,s4:334,s5:335,s6:336,s7:337,s8:338,s9:339,s10:340,s11:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[329]} run data modify entity @s data.gomoku.win append value 329
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:328,s1:327,s2:326,s3:325,s4:324,s5:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:330,s1:331,s2:332,s3:333,s4:334,s5:335,s6:336,s7:337,s8:338,s9:339,s10:340,s11:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:310,s1:291,s2:272,s3:253,s4:234,s5:215,s6:196,s7:177,s8:158,s9:139,s10:120,s11:101,s12:82,s13:63,s14:44,s15:25,s16:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[329]} run data modify entity @s data.gomoku.win append value 329
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:310,s1:291,s2:272,s3:253,s4:234,s5:215,s6:196,s7:177,s8:158,s9:139,s10:120,s11:101,s12:82,s13:63,s14:44,s15:25,s16:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:309,s1:289,s2:269,s3:249,s4:229,s5:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[329]} run data modify entity @s data.gomoku.win append value 329
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:309,s1:289,s2:269,s3:249,s4:229,s5:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:311,s1:293,s2:275,s3:257,s4:239,s5:221,s6:203,s7:185,s8:167,s9:149,s10:131,s11:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[329]} run data modify entity @s data.gomoku.win append value 329
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:311,s1:293,s2:275,s3:257,s4:239,s5:221,s6:203,s7:185,s8:167,s9:149,s10:131,s11:113}
