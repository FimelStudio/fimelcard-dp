execute unless score #b271 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:270,s1:269,s2:268,s3:267,s4:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:272,s1:273,s2:274,s3:275,s4:276,s5:277,s6:278,s7:279,s8:280,s9:281,s10:282,s11:283,s12:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[271]} run data modify entity @s data.gomoku.win append value 271
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:270,s1:269,s2:268,s3:267,s4:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:272,s1:273,s2:274,s3:275,s4:276,s5:277,s6:278,s7:279,s8:280,s9:281,s10:282,s11:283,s12:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:252,s1:233,s2:214,s3:195,s4:176,s5:157,s6:138,s7:119,s8:100,s9:81,s10:62,s11:43,s12:24,s13:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:290,s1:309,s2:328,s3:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[271]} run data modify entity @s data.gomoku.win append value 271
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:252,s1:233,s2:214,s3:195,s4:176,s5:157,s6:138,s7:119,s8:100,s9:81,s10:62,s11:43,s12:24,s13:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:290,s1:309,s2:328,s3:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:251,s1:231,s2:211,s3:191,s4:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:291,s1:311,s2:331,s3:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[271]} run data modify entity @s data.gomoku.win append value 271
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:251,s1:231,s2:211,s3:191,s4:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:291,s1:311,s2:331,s3:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:289,s1:307,s2:325,s3:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:253,s1:235,s2:217,s3:199,s4:181,s5:163,s6:145,s7:127,s8:109,s9:91,s10:73,s11:55,s12:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[271]} run data modify entity @s data.gomoku.win append value 271
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:289,s1:307,s2:325,s3:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:253,s1:235,s2:217,s3:199,s4:181,s5:163,s6:145,s7:127,s8:109,s9:91,s10:73,s11:55,s12:37}
