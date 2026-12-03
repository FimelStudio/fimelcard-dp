execute unless score #b357 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:356,s1:355,s2:354,s3:353,s4:352,s5:351,s6:350,s7:349,s8:348,s9:347,s10:346,s11:345,s12:344,s13:343,s14:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:358,s1:359,s2:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[357]} run data modify entity @s data.gomoku.win append value 357
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:356,s1:355,s2:354,s3:353,s4:352,s5:351,s6:350,s7:349,s8:348,s9:347,s10:346,s11:345,s12:344,s13:343,s14:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:358,s1:359,s2:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:338,s1:319,s2:300,s3:281,s4:262,s5:243,s6:224,s7:205,s8:186,s9:167,s10:148,s11:129,s12:110,s13:91,s14:72,s15:53,s16:34,s17:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[357]} run data modify entity @s data.gomoku.win append value 357
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:338,s1:319,s2:300,s3:281,s4:262,s5:243,s6:224,s7:205,s8:186,s9:167,s10:148,s11:129,s12:110,s13:91,s14:72,s15:53,s16:34,s17:15}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:337,s1:317,s2:297,s3:277,s4:257,s5:237,s6:217,s7:197,s8:177,s9:157,s10:137,s11:117,s12:97,s13:77,s14:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[357]} run data modify entity @s data.gomoku.win append value 357
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:337,s1:317,s2:297,s3:277,s4:257,s5:237,s6:217,s7:197,s8:177,s9:157,s10:137,s11:117,s12:97,s13:77,s14:57}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:339,s1:321,s2:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[357]} run data modify entity @s data.gomoku.win append value 357
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:339,s1:321,s2:303}
