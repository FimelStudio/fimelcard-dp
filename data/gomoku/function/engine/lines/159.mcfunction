execute unless score #b159 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:158,s1:157,s2:156,s3:155,s4:154,s5:153,s6:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:160,s1:161,s2:162,s3:163,s4:164,s5:165,s6:166,s7:167,s8:168,s9:169,s10:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[159]} run data modify entity @s data.gomoku.win append value 159
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:158,s1:157,s2:156,s3:155,s4:154,s5:153,s6:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:160,s1:161,s2:162,s3:163,s4:164,s5:165,s6:166,s7:167,s8:168,s9:169,s10:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:140,s1:121,s2:102,s3:83,s4:64,s5:45,s6:26,s7:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:178,s1:197,s2:216,s3:235,s4:254,s5:273,s6:292,s7:311,s8:330,s9:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[159]} run data modify entity @s data.gomoku.win append value 159
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:140,s1:121,s2:102,s3:83,s4:64,s5:45,s6:26,s7:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:178,s1:197,s2:216,s3:235,s4:254,s5:273,s6:292,s7:311,s8:330,s9:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:139,s1:119,s2:99,s3:79,s4:59,s5:39,s6:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:179,s1:199,s2:219,s3:239,s4:259,s5:279,s6:299,s7:319,s8:339,s9:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[159]} run data modify entity @s data.gomoku.win append value 159
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:139,s1:119,s2:99,s3:79,s4:59,s5:39,s6:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:179,s1:199,s2:219,s3:239,s4:259,s5:279,s6:299,s7:319,s8:339,s9:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:177,s1:195,s2:213,s3:231,s4:249,s5:267,s6:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:141,s1:123,s2:105,s3:87,s4:69,s5:51,s6:33,s7:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[159]} run data modify entity @s data.gomoku.win append value 159
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:177,s1:195,s2:213,s3:231,s4:249,s5:267,s6:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:141,s1:123,s2:105,s3:87,s4:69,s5:51,s6:33,s7:15}
