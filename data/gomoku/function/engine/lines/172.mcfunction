execute unless score #b172 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:173,s1:174,s2:175,s3:176,s4:177,s5:178,s6:179,s7:180,s8:181,s9:182,s10:183,s11:184,s12:185,s13:186,s14:187,s15:188,s16:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[172]} run data modify entity @s data.gomoku.win append value 172
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:173,s1:174,s2:175,s3:176,s4:177,s5:178,s6:179,s7:180,s8:181,s9:182,s10:183,s11:184,s12:185,s13:186,s14:187,s15:188,s16:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:153,s1:134,s2:115,s3:96,s4:77,s5:58,s6:39,s7:20,s8:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:191,s1:210,s2:229,s3:248,s4:267,s5:286,s6:305,s7:324,s8:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[172]} run data modify entity @s data.gomoku.win append value 172
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:153,s1:134,s2:115,s3:96,s4:77,s5:58,s6:39,s7:20,s8:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:191,s1:210,s2:229,s3:248,s4:267,s5:286,s6:305,s7:324,s8:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:192,s1:212,s2:232,s3:252,s4:272,s5:292,s6:312,s7:332,s8:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[172]} run data modify entity @s data.gomoku.win append value 172
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:192,s1:212,s2:232,s3:252,s4:272,s5:292,s6:312,s7:332,s8:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:154,s1:136,s2:118,s3:100,s4:82,s5:64,s6:46,s7:28,s8:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[172]} run data modify entity @s data.gomoku.win append value 172
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:154,s1:136,s2:118,s3:100,s4:82,s5:64,s6:46,s7:28,s8:10}
