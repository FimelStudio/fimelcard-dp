execute unless score #b342 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:343,s1:344,s2:345,s3:346,s4:347,s5:348,s6:349,s7:350,s8:351,s9:352,s10:353,s11:354,s12:355,s13:356,s14:357,s15:358,s16:359,s17:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[342]} run data modify entity @s data.gomoku.win append value 342
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:343,s1:344,s2:345,s3:346,s4:347,s5:348,s6:349,s7:350,s8:351,s9:352,s10:353,s11:354,s12:355,s13:356,s14:357,s15:358,s16:359,s17:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:323,s1:304,s2:285,s3:266,s4:247,s5:228,s6:209,s7:190,s8:171,s9:152,s10:133,s11:114,s12:95,s13:76,s14:57,s15:38,s16:19,s17:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[342]} run data modify entity @s data.gomoku.win append value 342
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:323,s1:304,s2:285,s3:266,s4:247,s5:228,s6:209,s7:190,s8:171,s9:152,s10:133,s11:114,s12:95,s13:76,s14:57,s15:38,s16:19,s17:0}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[342]} run data modify entity @s data.gomoku.win append value 342
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:324,s1:306,s2:288,s3:270,s4:252,s5:234,s6:216,s7:198,s8:180,s9:162,s10:144,s11:126,s12:108,s13:90,s14:72,s15:54,s16:36,s17:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[342]} run data modify entity @s data.gomoku.win append value 342
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:324,s1:306,s2:288,s3:270,s4:252,s5:234,s6:216,s7:198,s8:180,s9:162,s10:144,s11:126,s12:108,s13:90,s14:72,s15:54,s16:36,s17:18}
