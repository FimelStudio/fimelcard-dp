execute unless score #b152 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:153,s1:154,s2:155,s3:156,s4:157,s5:158,s6:159,s7:160,s8:161,s9:162,s10:163,s11:164,s12:165,s13:166,s14:167,s15:168,s16:169,s17:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[152]} run data modify entity @s data.gomoku.win append value 152
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:153,s1:154,s2:155,s3:156,s4:157,s5:158,s6:159,s7:160,s8:161,s9:162,s10:163,s11:164,s12:165,s13:166,s14:167,s15:168,s16:169,s17:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:133,s1:114,s2:95,s3:76,s4:57,s5:38,s6:19,s7:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:171,s1:190,s2:209,s3:228,s4:247,s5:266,s6:285,s7:304,s8:323,s9:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[152]} run data modify entity @s data.gomoku.win append value 152
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:133,s1:114,s2:95,s3:76,s4:57,s5:38,s6:19,s7:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:171,s1:190,s2:209,s3:228,s4:247,s5:266,s6:285,s7:304,s8:323,s9:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:172,s1:192,s2:212,s3:232,s4:252,s5:272,s6:292,s7:312,s8:332,s9:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[152]} run data modify entity @s data.gomoku.win append value 152
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:172,s1:192,s2:212,s3:232,s4:252,s5:272,s6:292,s7:312,s8:332,s9:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:134,s1:116,s2:98,s3:80,s4:62,s5:44,s6:26,s7:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[152]} run data modify entity @s data.gomoku.win append value 152
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:134,s1:116,s2:98,s3:80,s4:62,s5:44,s6:26,s7:8}
