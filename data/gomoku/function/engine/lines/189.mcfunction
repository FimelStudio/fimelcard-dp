execute unless score #b189 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:188,s1:187,s2:186,s3:185,s4:184,s5:183,s6:182,s7:181,s8:180,s9:179,s10:178,s11:177,s12:176,s13:175,s14:174,s15:173,s16:172,s17:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[189]} run data modify entity @s data.gomoku.win append value 189
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:188,s1:187,s2:186,s3:185,s4:184,s5:183,s6:182,s7:181,s8:180,s9:179,s10:178,s11:177,s12:176,s13:175,s14:174,s15:173,s16:172,s17:171}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:170,s1:151,s2:132,s3:113,s4:94,s5:75,s6:56,s7:37,s8:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:208,s1:227,s2:246,s3:265,s4:284,s5:303,s6:322,s7:341,s8:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[189]} run data modify entity @s data.gomoku.win append value 189
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:170,s1:151,s2:132,s3:113,s4:94,s5:75,s6:56,s7:37,s8:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:208,s1:227,s2:246,s3:265,s4:284,s5:303,s6:322,s7:341,s8:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:169,s1:149,s2:129,s3:109,s4:89,s5:69,s6:49,s7:29,s8:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[189]} run data modify entity @s data.gomoku.win append value 189
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:169,s1:149,s2:129,s3:109,s4:89,s5:69,s6:49,s7:29,s8:9}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:207,s1:225,s2:243,s3:261,s4:279,s5:297,s6:315,s7:333,s8:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[189]} run data modify entity @s data.gomoku.win append value 189
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:207,s1:225,s2:243,s3:261,s4:279,s5:297,s6:315,s7:333,s8:351}
