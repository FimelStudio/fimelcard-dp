execute unless score #b153 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:154,s1:155,s2:156,s3:157,s4:158,s5:159,s6:160,s7:161,s8:162,s9:163,s10:164,s11:165,s12:166,s13:167,s14:168,s15:169,s16:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[153]} run data modify entity @s data.gomoku.win append value 153
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:154,s1:155,s2:156,s3:157,s4:158,s5:159,s6:160,s7:161,s8:162,s9:163,s10:164,s11:165,s12:166,s13:167,s14:168,s15:169,s16:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:134,s1:115,s2:96,s3:77,s4:58,s5:39,s6:20,s7:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:172,s1:191,s2:210,s3:229,s4:248,s5:267,s6:286,s7:305,s8:324,s9:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[153]} run data modify entity @s data.gomoku.win append value 153
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:134,s1:115,s2:96,s3:77,s4:58,s5:39,s6:20,s7:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:172,s1:191,s2:210,s3:229,s4:248,s5:267,s6:286,s7:305,s8:324,s9:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:173,s1:193,s2:213,s3:233,s4:253,s5:273,s6:293,s7:313,s8:333,s9:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[153]} run data modify entity @s data.gomoku.win append value 153
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:173,s1:193,s2:213,s3:233,s4:253,s5:273,s6:293,s7:313,s8:333,s9:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:135,s1:117,s2:99,s3:81,s4:63,s5:45,s6:27,s7:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[153]} run data modify entity @s data.gomoku.win append value 153
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:135,s1:117,s2:99,s3:81,s4:63,s5:45,s6:27,s7:9}
