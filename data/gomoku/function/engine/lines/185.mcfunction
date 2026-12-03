execute unless score #b185 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:184,s1:183,s2:182,s3:181,s4:180,s5:179,s6:178,s7:177,s8:176,s9:175,s10:174,s11:173,s12:172,s13:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:186,s1:187,s2:188,s3:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[185]} run data modify entity @s data.gomoku.win append value 185
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:184,s1:183,s2:182,s3:181,s4:180,s5:179,s6:178,s7:177,s8:176,s9:175,s10:174,s11:173,s12:172,s13:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:186,s1:187,s2:188,s3:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:166,s1:147,s2:128,s3:109,s4:90,s5:71,s6:52,s7:33,s8:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:204,s1:223,s2:242,s3:261,s4:280,s5:299,s6:318,s7:337,s8:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[185]} run data modify entity @s data.gomoku.win append value 185
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:166,s1:147,s2:128,s3:109,s4:90,s5:71,s6:52,s7:33,s8:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:204,s1:223,s2:242,s3:261,s4:280,s5:299,s6:318,s7:337,s8:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:165,s1:145,s2:125,s3:105,s4:85,s5:65,s6:45,s7:25,s8:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:205,s1:225,s2:245,s3:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[185]} run data modify entity @s data.gomoku.win append value 185
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:165,s1:145,s2:125,s3:105,s4:85,s5:65,s6:45,s7:25,s8:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:205,s1:225,s2:245,s3:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:203,s1:221,s2:239,s3:257,s4:275,s5:293,s6:311,s7:329,s8:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:167,s1:149,s2:131,s3:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[185]} run data modify entity @s data.gomoku.win append value 185
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:203,s1:221,s2:239,s3:257,s4:275,s5:293,s6:311,s7:329,s8:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:167,s1:149,s2:131,s3:113}
