execute unless score #b338 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:337,s1:336,s2:335,s3:334,s4:333,s5:332,s6:331,s7:330,s8:329,s9:328,s10:327,s11:326,s12:325,s13:324,s14:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:339,s1:340,s2:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[338]} run data modify entity @s data.gomoku.win append value 338
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:337,s1:336,s2:335,s3:334,s4:333,s5:332,s6:331,s7:330,s8:329,s9:328,s10:327,s11:326,s12:325,s13:324,s14:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:339,s1:340,s2:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:319,s1:300,s2:281,s3:262,s4:243,s5:224,s6:205,s7:186,s8:167,s9:148,s10:129,s11:110,s12:91,s13:72,s14:53,s15:34,s16:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[338]} run data modify entity @s data.gomoku.win append value 338
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:319,s1:300,s2:281,s3:262,s4:243,s5:224,s6:205,s7:186,s8:167,s9:148,s10:129,s11:110,s12:91,s13:72,s14:53,s15:34,s16:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:318,s1:298,s2:278,s3:258,s4:238,s5:218,s6:198,s7:178,s8:158,s9:138,s10:118,s11:98,s12:78,s13:58,s14:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[338]} run data modify entity @s data.gomoku.win append value 338
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:318,s1:298,s2:278,s3:258,s4:238,s5:218,s6:198,s7:178,s8:158,s9:138,s10:118,s11:98,s12:78,s13:58,s14:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:356}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:320,s1:302,s2:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[338]} run data modify entity @s data.gomoku.win append value 338
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:356}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:320,s1:302,s2:284}
