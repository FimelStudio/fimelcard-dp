execute unless score #b133 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:134,s1:135,s2:136,s3:137,s4:138,s5:139,s6:140,s7:141,s8:142,s9:143,s10:144,s11:145,s12:146,s13:147,s14:148,s15:149,s16:150,s17:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[133]} run data modify entity @s data.gomoku.win append value 133
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:134,s1:135,s2:136,s3:137,s4:138,s5:139,s6:140,s7:141,s8:142,s9:143,s10:144,s11:145,s12:146,s13:147,s14:148,s15:149,s16:150,s17:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:114,s1:95,s2:76,s3:57,s4:38,s5:19,s6:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:152,s1:171,s2:190,s3:209,s4:228,s5:247,s6:266,s7:285,s8:304,s9:323,s10:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[133]} run data modify entity @s data.gomoku.win append value 133
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:114,s1:95,s2:76,s3:57,s4:38,s5:19,s6:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:152,s1:171,s2:190,s3:209,s4:228,s5:247,s6:266,s7:285,s8:304,s9:323,s10:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:153,s1:173,s2:193,s3:213,s4:233,s5:253,s6:273,s7:293,s8:313,s9:333,s10:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[133]} run data modify entity @s data.gomoku.win append value 133
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:153,s1:173,s2:193,s3:213,s4:233,s5:253,s6:273,s7:293,s8:313,s9:333,s10:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:115,s1:97,s2:79,s3:61,s4:43,s5:25,s6:7}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[133]} run data modify entity @s data.gomoku.win append value 133
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:115,s1:97,s2:79,s3:61,s4:43,s5:25,s6:7}
