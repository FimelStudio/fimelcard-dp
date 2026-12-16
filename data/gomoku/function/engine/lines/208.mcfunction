execute unless score #b208 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:207,s1:206,s2:205,s3:204,s4:203,s5:202,s6:201,s7:200,s8:199,s9:198,s10:197,s11:196,s12:195,s13:194,s14:193,s15:192,s16:191,s17:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[208]} run data modify entity @s data.gomoku.win append value 208
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:207,s1:206,s2:205,s3:204,s4:203,s5:202,s6:201,s7:200,s8:199,s9:198,s10:197,s11:196,s12:195,s13:194,s14:193,s15:192,s16:191,s17:190}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:189,s1:170,s2:151,s3:132,s4:113,s5:94,s6:75,s7:56,s8:37,s9:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:227,s1:246,s2:265,s3:284,s4:303,s5:322,s6:341,s7:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[208]} run data modify entity @s data.gomoku.win append value 208
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:189,s1:170,s2:151,s3:132,s4:113,s5:94,s6:75,s7:56,s8:37,s9:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:227,s1:246,s2:265,s3:284,s4:303,s5:322,s6:341,s7:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:188,s1:168,s2:148,s3:128,s4:108,s5:88,s6:68,s7:48,s8:28,s9:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[208]} run data modify entity @s data.gomoku.win append value 208
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:188,s1:168,s2:148,s3:128,s4:108,s5:88,s6:68,s7:48,s8:28,s9:8}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:226,s1:244,s2:262,s3:280,s4:298,s5:316,s6:334,s7:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[208]} run data modify entity @s data.gomoku.win append value 208
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:226,s1:244,s2:262,s3:280,s4:298,s5:316,s6:334,s7:352}
