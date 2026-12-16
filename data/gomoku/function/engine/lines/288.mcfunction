execute unless score #b288 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:287,s1:286,s2:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:289,s1:290,s2:291,s3:292,s4:293,s5:294,s6:295,s7:296,s8:297,s9:298,s10:299,s11:300,s12:301,s13:302,s14:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[288]} run data modify entity @s data.gomoku.win append value 288
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:287,s1:286,s2:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:289,s1:290,s2:291,s3:292,s4:293,s5:294,s6:295,s7:296,s8:297,s9:298,s10:299,s11:300,s12:301,s13:302,s14:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:269,s1:250,s2:231,s3:212,s4:193,s5:174,s6:155,s7:136,s8:117,s9:98,s10:79,s11:60,s12:41,s13:22,s14:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:307,s1:326,s2:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[288]} run data modify entity @s data.gomoku.win append value 288
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:269,s1:250,s2:231,s3:212,s4:193,s5:174,s6:155,s7:136,s8:117,s9:98,s10:79,s11:60,s12:41,s13:22,s14:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:307,s1:326,s2:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:268,s1:248,s2:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:308,s1:328,s2:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[288]} run data modify entity @s data.gomoku.win append value 288
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:268,s1:248,s2:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:308,s1:328,s2:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:306,s1:324,s2:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:270,s1:252,s2:234,s3:216,s4:198,s5:180,s6:162,s7:144,s8:126,s9:108,s10:90,s11:72,s12:54,s13:36,s14:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[288]} run data modify entity @s data.gomoku.win append value 288
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:306,s1:324,s2:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:270,s1:252,s2:234,s3:216,s4:198,s5:180,s6:162,s7:144,s8:126,s9:108,s10:90,s11:72,s12:54,s13:36,s14:18}
