execute unless score #b192 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:191,s1:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:193,s1:194,s2:195,s3:196,s4:197,s5:198,s6:199,s7:200,s8:201,s9:202,s10:203,s11:204,s12:205,s13:206,s14:207,s15:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[192]} run data modify entity @s data.gomoku.win append value 192
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:191,s1:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:193,s1:194,s2:195,s3:196,s4:197,s5:198,s6:199,s7:200,s8:201,s9:202,s10:203,s11:204,s12:205,s13:206,s14:207,s15:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:173,s1:154,s2:135,s3:116,s4:97,s5:78,s6:59,s7:40,s8:21,s9:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:211,s1:230,s2:249,s3:268,s4:287,s5:306,s6:325,s7:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[192]} run data modify entity @s data.gomoku.win append value 192
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:173,s1:154,s2:135,s3:116,s4:97,s5:78,s6:59,s7:40,s8:21,s9:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:211,s1:230,s2:249,s3:268,s4:287,s5:306,s6:325,s7:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:172,s1:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:212,s1:232,s2:252,s3:272,s4:292,s5:312,s6:332,s7:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[192]} run data modify entity @s data.gomoku.win append value 192
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:172,s1:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:212,s1:232,s2:252,s3:272,s4:292,s5:312,s6:332,s7:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:210,s1:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:174,s1:156,s2:138,s3:120,s4:102,s5:84,s6:66,s7:48,s8:30,s9:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[192]} run data modify entity @s data.gomoku.win append value 192
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:210,s1:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:174,s1:156,s2:138,s3:120,s4:102,s5:84,s6:66,s7:48,s8:30,s9:12}
