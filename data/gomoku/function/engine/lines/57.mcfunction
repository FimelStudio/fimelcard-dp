execute unless score #b57 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:58,s1:59,s2:60,s3:61,s4:62,s5:63,s6:64,s7:65,s8:66,s9:67,s10:68,s11:69,s12:70,s13:71,s14:72,s15:73,s16:74,s17:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[57]} run data modify entity @s data.gomoku.win append value 57
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:58,s1:59,s2:60,s3:61,s4:62,s5:63,s6:64,s7:65,s8:66,s9:67,s10:68,s11:69,s12:70,s13:71,s14:72,s15:73,s16:74,s17:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:38,s1:19,s2:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:76,s1:95,s2:114,s3:133,s4:152,s5:171,s6:190,s7:209,s8:228,s9:247,s10:266,s11:285,s12:304,s13:323,s14:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[57]} run data modify entity @s data.gomoku.win append value 57
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:38,s1:19,s2:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:76,s1:95,s2:114,s3:133,s4:152,s5:171,s6:190,s7:209,s8:228,s9:247,s10:266,s11:285,s12:304,s13:323,s14:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:77,s1:97,s2:117,s3:137,s4:157,s5:177,s6:197,s7:217,s8:237,s9:257,s10:277,s11:297,s12:317,s13:337,s14:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[57]} run data modify entity @s data.gomoku.win append value 57
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:77,s1:97,s2:117,s3:137,s4:157,s5:177,s6:197,s7:217,s8:237,s9:257,s10:277,s11:297,s12:317,s13:337,s14:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:39,s1:21,s2:3}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[57]} run data modify entity @s data.gomoku.win append value 57
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:39,s1:21,s2:3}
