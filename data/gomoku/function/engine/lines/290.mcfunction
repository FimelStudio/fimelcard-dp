execute unless score #b290 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:289,s1:288,s2:287,s3:286,s4:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:291,s1:292,s2:293,s3:294,s4:295,s5:296,s6:297,s7:298,s8:299,s9:300,s10:301,s11:302,s12:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[290]} run data modify entity @s data.gomoku.win append value 290
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:289,s1:288,s2:287,s3:286,s4:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:291,s1:292,s2:293,s3:294,s4:295,s5:296,s6:297,s7:298,s8:299,s9:300,s10:301,s11:302,s12:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:271,s1:252,s2:233,s3:214,s4:195,s5:176,s6:157,s7:138,s8:119,s9:100,s10:81,s11:62,s12:43,s13:24,s14:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:309,s1:328,s2:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[290]} run data modify entity @s data.gomoku.win append value 290
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:271,s1:252,s2:233,s3:214,s4:195,s5:176,s6:157,s7:138,s8:119,s9:100,s10:81,s11:62,s12:43,s13:24,s14:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:309,s1:328,s2:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:270,s1:250,s2:230,s3:210,s4:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:310,s1:330,s2:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[290]} run data modify entity @s data.gomoku.win append value 290
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:270,s1:250,s2:230,s3:210,s4:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:310,s1:330,s2:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:308,s1:326,s2:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:272,s1:254,s2:236,s3:218,s4:200,s5:182,s6:164,s7:146,s8:128,s9:110,s10:92,s11:74,s12:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[290]} run data modify entity @s data.gomoku.win append value 290
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:308,s1:326,s2:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:272,s1:254,s2:236,s3:218,s4:200,s5:182,s6:164,s7:146,s8:128,s9:110,s10:92,s11:74,s12:56}
