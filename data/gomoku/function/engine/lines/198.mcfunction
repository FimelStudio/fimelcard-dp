execute unless score #b198 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:197,s1:196,s2:195,s3:194,s4:193,s5:192,s6:191,s7:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:199,s1:200,s2:201,s3:202,s4:203,s5:204,s6:205,s7:206,s8:207,s9:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[198]} run data modify entity @s data.gomoku.win append value 198
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:197,s1:196,s2:195,s3:194,s4:193,s5:192,s6:191,s7:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:199,s1:200,s2:201,s3:202,s4:203,s5:204,s6:205,s7:206,s8:207,s9:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:179,s1:160,s2:141,s3:122,s4:103,s5:84,s6:65,s7:46,s8:27,s9:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:217,s1:236,s2:255,s3:274,s4:293,s5:312,s6:331,s7:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[198]} run data modify entity @s data.gomoku.win append value 198
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:179,s1:160,s2:141,s3:122,s4:103,s5:84,s6:65,s7:46,s8:27,s9:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:217,s1:236,s2:255,s3:274,s4:293,s5:312,s6:331,s7:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:178,s1:158,s2:138,s3:118,s4:98,s5:78,s6:58,s7:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:218,s1:238,s2:258,s3:278,s4:298,s5:318,s6:338,s7:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[198]} run data modify entity @s data.gomoku.win append value 198
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:178,s1:158,s2:138,s3:118,s4:98,s5:78,s6:58,s7:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:218,s1:238,s2:258,s3:278,s4:298,s5:318,s6:338,s7:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:216,s1:234,s2:252,s3:270,s4:288,s5:306,s6:324,s7:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:180,s1:162,s2:144,s3:126,s4:108,s5:90,s6:72,s7:54,s8:36,s9:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[198]} run data modify entity @s data.gomoku.win append value 198
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:216,s1:234,s2:252,s3:270,s4:288,s5:306,s6:324,s7:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:180,s1:162,s2:144,s3:126,s4:108,s5:90,s6:72,s7:54,s8:36,s9:18}
