execute unless score #b333 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:332,s1:331,s2:330,s3:329,s4:328,s5:327,s6:326,s7:325,s8:324,s9:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:334,s1:335,s2:336,s3:337,s4:338,s5:339,s6:340,s7:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[333]} run data modify entity @s data.gomoku.win append value 333
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:332,s1:331,s2:330,s3:329,s4:328,s5:327,s6:326,s7:325,s8:324,s9:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:334,s1:335,s2:336,s3:337,s4:338,s5:339,s6:340,s7:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:314,s1:295,s2:276,s3:257,s4:238,s5:219,s6:200,s7:181,s8:162,s9:143,s10:124,s11:105,s12:86,s13:67,s14:48,s15:29,s16:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[333]} run data modify entity @s data.gomoku.win append value 333
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:314,s1:295,s2:276,s3:257,s4:238,s5:219,s6:200,s7:181,s8:162,s9:143,s10:124,s11:105,s12:86,s13:67,s14:48,s15:29,s16:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:313,s1:293,s2:273,s3:253,s4:233,s5:213,s6:193,s7:173,s8:153,s9:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[333]} run data modify entity @s data.gomoku.win append value 333
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:313,s1:293,s2:273,s3:253,s4:233,s5:213,s6:193,s7:173,s8:153,s9:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:315,s1:297,s2:279,s3:261,s4:243,s5:225,s6:207,s7:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[333]} run data modify entity @s data.gomoku.win append value 333
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:315,s1:297,s2:279,s3:261,s4:243,s5:225,s6:207,s7:189}
