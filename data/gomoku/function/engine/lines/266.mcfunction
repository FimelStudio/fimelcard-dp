execute unless score #b266 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:267,s1:268,s2:269,s3:270,s4:271,s5:272,s6:273,s7:274,s8:275,s9:276,s10:277,s11:278,s12:279,s13:280,s14:281,s15:282,s16:283,s17:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[266]} run data modify entity @s data.gomoku.win append value 266
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:267,s1:268,s2:269,s3:270,s4:271,s5:272,s6:273,s7:274,s8:275,s9:276,s10:277,s11:278,s12:279,s13:280,s14:281,s15:282,s16:283,s17:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:247,s1:228,s2:209,s3:190,s4:171,s5:152,s6:133,s7:114,s8:95,s9:76,s10:57,s11:38,s12:19,s13:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:285,s1:304,s2:323,s3:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[266]} run data modify entity @s data.gomoku.win append value 266
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:247,s1:228,s2:209,s3:190,s4:171,s5:152,s6:133,s7:114,s8:95,s9:76,s10:57,s11:38,s12:19,s13:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:285,s1:304,s2:323,s3:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:286,s1:306,s2:326,s3:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[266]} run data modify entity @s data.gomoku.win append value 266
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:286,s1:306,s2:326,s3:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:248,s1:230,s2:212,s3:194,s4:176,s5:158,s6:140,s7:122,s8:104,s9:86,s10:68,s11:50,s12:32,s13:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[266]} run data modify entity @s data.gomoku.win append value 266
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:248,s1:230,s2:212,s3:194,s4:176,s5:158,s6:140,s7:122,s8:104,s9:86,s10:68,s11:50,s12:32,s13:14}
