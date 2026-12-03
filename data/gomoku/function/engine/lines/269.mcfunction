execute unless score #b269 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:268,s1:267,s2:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:270,s1:271,s2:272,s3:273,s4:274,s5:275,s6:276,s7:277,s8:278,s9:279,s10:280,s11:281,s12:282,s13:283,s14:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[269]} run data modify entity @s data.gomoku.win append value 269
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:268,s1:267,s2:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:270,s1:271,s2:272,s3:273,s4:274,s5:275,s6:276,s7:277,s8:278,s9:279,s10:280,s11:281,s12:282,s13:283,s14:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:250,s1:231,s2:212,s3:193,s4:174,s5:155,s6:136,s7:117,s8:98,s9:79,s10:60,s11:41,s12:22,s13:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:288,s1:307,s2:326,s3:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[269]} run data modify entity @s data.gomoku.win append value 269
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:250,s1:231,s2:212,s3:193,s4:174,s5:155,s6:136,s7:117,s8:98,s9:79,s10:60,s11:41,s12:22,s13:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:288,s1:307,s2:326,s3:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:249,s1:229,s2:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:289,s1:309,s2:329,s3:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[269]} run data modify entity @s data.gomoku.win append value 269
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:249,s1:229,s2:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:289,s1:309,s2:329,s3:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:287,s1:305,s2:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:251,s1:233,s2:215,s3:197,s4:179,s5:161,s6:143,s7:125,s8:107,s9:89,s10:71,s11:53,s12:35,s13:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[269]} run data modify entity @s data.gomoku.win append value 269
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:287,s1:305,s2:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:251,s1:233,s2:215,s3:197,s4:179,s5:161,s6:143,s7:125,s8:107,s9:89,s10:71,s11:53,s12:35,s13:17}
