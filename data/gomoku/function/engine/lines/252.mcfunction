execute unless score #b252 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:251,s1:250,s2:249,s3:248,s4:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:253,s1:254,s2:255,s3:256,s4:257,s5:258,s6:259,s7:260,s8:261,s9:262,s10:263,s11:264,s12:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[252]} run data modify entity @s data.gomoku.win append value 252
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:251,s1:250,s2:249,s3:248,s4:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:253,s1:254,s2:255,s3:256,s4:257,s5:258,s6:259,s7:260,s8:261,s9:262,s10:263,s11:264,s12:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:233,s1:214,s2:195,s3:176,s4:157,s5:138,s6:119,s7:100,s8:81,s9:62,s10:43,s11:24,s12:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:271,s1:290,s2:309,s3:328,s4:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[252]} run data modify entity @s data.gomoku.win append value 252
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:233,s1:214,s2:195,s3:176,s4:157,s5:138,s6:119,s7:100,s8:81,s9:62,s10:43,s11:24,s12:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:271,s1:290,s2:309,s3:328,s4:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:232,s1:212,s2:192,s3:172,s4:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:272,s1:292,s2:312,s3:332,s4:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[252]} run data modify entity @s data.gomoku.win append value 252
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:232,s1:212,s2:192,s3:172,s4:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:272,s1:292,s2:312,s3:332,s4:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:270,s1:288,s2:306,s3:324,s4:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:234,s1:216,s2:198,s3:180,s4:162,s5:144,s6:126,s7:108,s8:90,s9:72,s10:54,s11:36,s12:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[252]} run data modify entity @s data.gomoku.win append value 252
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:270,s1:288,s2:306,s3:324,s4:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:234,s1:216,s2:198,s3:180,s4:162,s5:144,s6:126,s7:108,s8:90,s9:72,s10:54,s11:36,s12:18}
