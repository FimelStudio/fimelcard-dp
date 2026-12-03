execute unless score #b360 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:359,s1:358,s2:357,s3:356,s4:355,s5:354,s6:353,s7:352,s8:351,s9:350,s10:349,s11:348,s12:347,s13:346,s14:345,s15:344,s16:343,s17:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[360]} run data modify entity @s data.gomoku.win append value 360
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:359,s1:358,s2:357,s3:356,s4:355,s5:354,s6:353,s7:352,s8:351,s9:350,s10:349,s11:348,s12:347,s13:346,s14:345,s15:344,s16:343,s17:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:341,s1:322,s2:303,s3:284,s4:265,s5:246,s6:227,s7:208,s8:189,s9:170,s10:151,s11:132,s12:113,s13:94,s14:75,s15:56,s16:37,s17:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[360]} run data modify entity @s data.gomoku.win append value 360
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:341,s1:322,s2:303,s3:284,s4:265,s5:246,s6:227,s7:208,s8:189,s9:170,s10:151,s11:132,s12:113,s13:94,s14:75,s15:56,s16:37,s17:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:340,s1:320,s2:300,s3:280,s4:260,s5:240,s6:220,s7:200,s8:180,s9:160,s10:140,s11:120,s12:100,s13:80,s14:60,s15:40,s16:20,s17:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[360]} run data modify entity @s data.gomoku.win append value 360
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:340,s1:320,s2:300,s3:280,s4:260,s5:240,s6:220,s7:200,s8:180,s9:160,s10:140,s11:120,s12:100,s13:80,s14:60,s15:40,s16:20,s17:0}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[360]} run data modify entity @s data.gomoku.win append value 360
