execute unless score #b193 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:192,s1:191,s2:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:194,s1:195,s2:196,s3:197,s4:198,s5:199,s6:200,s7:201,s8:202,s9:203,s10:204,s11:205,s12:206,s13:207,s14:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[193]} run data modify entity @s data.gomoku.win append value 193
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:192,s1:191,s2:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:194,s1:195,s2:196,s3:197,s4:198,s5:199,s6:200,s7:201,s8:202,s9:203,s10:204,s11:205,s12:206,s13:207,s14:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:174,s1:155,s2:136,s3:117,s4:98,s5:79,s6:60,s7:41,s8:22,s9:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:212,s1:231,s2:250,s3:269,s4:288,s5:307,s6:326,s7:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[193]} run data modify entity @s data.gomoku.win append value 193
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:174,s1:155,s2:136,s3:117,s4:98,s5:79,s6:60,s7:41,s8:22,s9:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:212,s1:231,s2:250,s3:269,s4:288,s5:307,s6:326,s7:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:173,s1:153,s2:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:213,s1:233,s2:253,s3:273,s4:293,s5:313,s6:333,s7:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[193]} run data modify entity @s data.gomoku.win append value 193
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:173,s1:153,s2:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:213,s1:233,s2:253,s3:273,s4:293,s5:313,s6:333,s7:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:211,s1:229,s2:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:175,s1:157,s2:139,s3:121,s4:103,s5:85,s6:67,s7:49,s8:31,s9:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[193]} run data modify entity @s data.gomoku.win append value 193
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:211,s1:229,s2:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:175,s1:157,s2:139,s3:121,s4:103,s5:85,s6:67,s7:49,s8:31,s9:13}
