execute unless score #b230 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:229,s1:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:231,s1:232,s2:233,s3:234,s4:235,s5:236,s6:237,s7:238,s8:239,s9:240,s10:241,s11:242,s12:243,s13:244,s14:245,s15:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[230]} run data modify entity @s data.gomoku.win append value 230
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:229,s1:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:231,s1:232,s2:233,s3:234,s4:235,s5:236,s6:237,s7:238,s8:239,s9:240,s10:241,s11:242,s12:243,s13:244,s14:245,s15:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:211,s1:192,s2:173,s3:154,s4:135,s5:116,s6:97,s7:78,s8:59,s9:40,s10:21,s11:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:249,s1:268,s2:287,s3:306,s4:325,s5:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[230]} run data modify entity @s data.gomoku.win append value 230
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:211,s1:192,s2:173,s3:154,s4:135,s5:116,s6:97,s7:78,s8:59,s9:40,s10:21,s11:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:249,s1:268,s2:287,s3:306,s4:325,s5:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:210,s1:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:250,s1:270,s2:290,s3:310,s4:330,s5:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[230]} run data modify entity @s data.gomoku.win append value 230
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:210,s1:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:250,s1:270,s2:290,s3:310,s4:330,s5:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:248,s1:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:212,s1:194,s2:176,s3:158,s4:140,s5:122,s6:104,s7:86,s8:68,s9:50,s10:32,s11:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[230]} run data modify entity @s data.gomoku.win append value 230
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:248,s1:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:212,s1:194,s2:176,s3:158,s4:140,s5:122,s6:104,s7:86,s8:68,s9:50,s10:32,s11:14}
