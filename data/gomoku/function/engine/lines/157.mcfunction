execute unless score #b157 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:156,s1:155,s2:154,s3:153,s4:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:158,s1:159,s2:160,s3:161,s4:162,s5:163,s6:164,s7:165,s8:166,s9:167,s10:168,s11:169,s12:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[157]} run data modify entity @s data.gomoku.win append value 157
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:156,s1:155,s2:154,s3:153,s4:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:158,s1:159,s2:160,s3:161,s4:162,s5:163,s6:164,s7:165,s8:166,s9:167,s10:168,s11:169,s12:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:138,s1:119,s2:100,s3:81,s4:62,s5:43,s6:24,s7:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:176,s1:195,s2:214,s3:233,s4:252,s5:271,s6:290,s7:309,s8:328,s9:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[157]} run data modify entity @s data.gomoku.win append value 157
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:138,s1:119,s2:100,s3:81,s4:62,s5:43,s6:24,s7:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:176,s1:195,s2:214,s3:233,s4:252,s5:271,s6:290,s7:309,s8:328,s9:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:137,s1:117,s2:97,s3:77,s4:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:177,s1:197,s2:217,s3:237,s4:257,s5:277,s6:297,s7:317,s8:337,s9:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[157]} run data modify entity @s data.gomoku.win append value 157
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:137,s1:117,s2:97,s3:77,s4:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:177,s1:197,s2:217,s3:237,s4:257,s5:277,s6:297,s7:317,s8:337,s9:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:175,s1:193,s2:211,s3:229,s4:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:139,s1:121,s2:103,s3:85,s4:67,s5:49,s6:31,s7:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[157]} run data modify entity @s data.gomoku.win append value 157
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:175,s1:193,s2:211,s3:229,s4:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:139,s1:121,s2:103,s3:85,s4:67,s5:49,s6:31,s7:13}
