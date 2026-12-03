execute unless score #b249 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:248,s1:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:250,s1:251,s2:252,s3:253,s4:254,s5:255,s6:256,s7:257,s8:258,s9:259,s10:260,s11:261,s12:262,s13:263,s14:264,s15:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[249]} run data modify entity @s data.gomoku.win append value 249
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:248,s1:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:250,s1:251,s2:252,s3:253,s4:254,s5:255,s6:256,s7:257,s8:258,s9:259,s10:260,s11:261,s12:262,s13:263,s14:264,s15:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:230,s1:211,s2:192,s3:173,s4:154,s5:135,s6:116,s7:97,s8:78,s9:59,s10:40,s11:21,s12:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:268,s1:287,s2:306,s3:325,s4:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[249]} run data modify entity @s data.gomoku.win append value 249
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:230,s1:211,s2:192,s3:173,s4:154,s5:135,s6:116,s7:97,s8:78,s9:59,s10:40,s11:21,s12:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:268,s1:287,s2:306,s3:325,s4:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:229,s1:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:269,s1:289,s2:309,s3:329,s4:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[249]} run data modify entity @s data.gomoku.win append value 249
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:229,s1:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:269,s1:289,s2:309,s3:329,s4:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:267,s1:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:231,s1:213,s2:195,s3:177,s4:159,s5:141,s6:123,s7:105,s8:87,s9:69,s10:51,s11:33,s12:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[249]} run data modify entity @s data.gomoku.win append value 249
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:267,s1:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:231,s1:213,s2:195,s3:177,s4:159,s5:141,s6:123,s7:105,s8:87,s9:69,s10:51,s11:33,s12:15}
