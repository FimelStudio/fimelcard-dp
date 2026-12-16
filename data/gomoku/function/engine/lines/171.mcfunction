execute unless score #b171 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:172,s1:173,s2:174,s3:175,s4:176,s5:177,s6:178,s7:179,s8:180,s9:181,s10:182,s11:183,s12:184,s13:185,s14:186,s15:187,s16:188,s17:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[171]} run data modify entity @s data.gomoku.win append value 171
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:172,s1:173,s2:174,s3:175,s4:176,s5:177,s6:178,s7:179,s8:180,s9:181,s10:182,s11:183,s12:184,s13:185,s14:186,s15:187,s16:188,s17:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:152,s1:133,s2:114,s3:95,s4:76,s5:57,s6:38,s7:19,s8:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:190,s1:209,s2:228,s3:247,s4:266,s5:285,s6:304,s7:323,s8:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[171]} run data modify entity @s data.gomoku.win append value 171
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:152,s1:133,s2:114,s3:95,s4:76,s5:57,s6:38,s7:19,s8:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:190,s1:209,s2:228,s3:247,s4:266,s5:285,s6:304,s7:323,s8:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:191,s1:211,s2:231,s3:251,s4:271,s5:291,s6:311,s7:331,s8:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[171]} run data modify entity @s data.gomoku.win append value 171
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:191,s1:211,s2:231,s3:251,s4:271,s5:291,s6:311,s7:331,s8:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:153,s1:135,s2:117,s3:99,s4:81,s5:63,s6:45,s7:27,s8:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[171]} run data modify entity @s data.gomoku.win append value 171
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:153,s1:135,s2:117,s3:99,s4:81,s5:63,s6:45,s7:27,s8:9}
