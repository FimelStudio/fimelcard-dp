execute unless score #b134 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:135,s1:136,s2:137,s3:138,s4:139,s5:140,s6:141,s7:142,s8:143,s9:144,s10:145,s11:146,s12:147,s13:148,s14:149,s15:150,s16:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[134]} run data modify entity @s data.gomoku.win append value 134
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:135,s1:136,s2:137,s3:138,s4:139,s5:140,s6:141,s7:142,s8:143,s9:144,s10:145,s11:146,s12:147,s13:148,s14:149,s15:150,s16:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:115,s1:96,s2:77,s3:58,s4:39,s5:20,s6:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:153,s1:172,s2:191,s3:210,s4:229,s5:248,s6:267,s7:286,s8:305,s9:324,s10:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[134]} run data modify entity @s data.gomoku.win append value 134
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:115,s1:96,s2:77,s3:58,s4:39,s5:20,s6:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:153,s1:172,s2:191,s3:210,s4:229,s5:248,s6:267,s7:286,s8:305,s9:324,s10:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:154,s1:174,s2:194,s3:214,s4:234,s5:254,s6:274,s7:294,s8:314,s9:334,s10:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[134]} run data modify entity @s data.gomoku.win append value 134
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:154,s1:174,s2:194,s3:214,s4:234,s5:254,s6:274,s7:294,s8:314,s9:334,s10:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:116,s1:98,s2:80,s3:62,s4:44,s5:26,s6:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[134]} run data modify entity @s data.gomoku.win append value 134
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:116,s1:98,s2:80,s3:62,s4:44,s5:26,s6:8}
