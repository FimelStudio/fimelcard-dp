execute unless score #b190 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:191,s1:192,s2:193,s3:194,s4:195,s5:196,s6:197,s7:198,s8:199,s9:200,s10:201,s11:202,s12:203,s13:204,s14:205,s15:206,s16:207,s17:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[190]} run data modify entity @s data.gomoku.win append value 190
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:191,s1:192,s2:193,s3:194,s4:195,s5:196,s6:197,s7:198,s8:199,s9:200,s10:201,s11:202,s12:203,s13:204,s14:205,s15:206,s16:207,s17:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:171,s1:152,s2:133,s3:114,s4:95,s5:76,s6:57,s7:38,s8:19,s9:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:209,s1:228,s2:247,s3:266,s4:285,s5:304,s6:323,s7:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[190]} run data modify entity @s data.gomoku.win append value 190
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:171,s1:152,s2:133,s3:114,s4:95,s5:76,s6:57,s7:38,s8:19,s9:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:209,s1:228,s2:247,s3:266,s4:285,s5:304,s6:323,s7:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:210,s1:230,s2:250,s3:270,s4:290,s5:310,s6:330,s7:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[190]} run data modify entity @s data.gomoku.win append value 190
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:210,s1:230,s2:250,s3:270,s4:290,s5:310,s6:330,s7:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:172,s1:154,s2:136,s3:118,s4:100,s5:82,s6:64,s7:46,s8:28,s9:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[190]} run data modify entity @s data.gomoku.win append value 190
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:172,s1:154,s2:136,s3:118,s4:100,s5:82,s6:64,s7:46,s8:28,s9:10}
