execute unless score #b313 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:312,s1:311,s2:310,s3:309,s4:308,s5:307,s6:306,s7:305,s8:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:314,s1:315,s2:316,s3:317,s4:318,s5:319,s6:320,s7:321,s8:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[313]} run data modify entity @s data.gomoku.win append value 313
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:312,s1:311,s2:310,s3:309,s4:308,s5:307,s6:306,s7:305,s8:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:314,s1:315,s2:316,s3:317,s4:318,s5:319,s6:320,s7:321,s8:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:294,s1:275,s2:256,s3:237,s4:218,s5:199,s6:180,s7:161,s8:142,s9:123,s10:104,s11:85,s12:66,s13:47,s14:28,s15:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:332,s1:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[313]} run data modify entity @s data.gomoku.win append value 313
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:294,s1:275,s2:256,s3:237,s4:218,s5:199,s6:180,s7:161,s8:142,s9:123,s10:104,s11:85,s12:66,s13:47,s14:28,s15:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:332,s1:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:293,s1:273,s2:253,s3:233,s4:213,s5:193,s6:173,s7:153,s8:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:333,s1:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[313]} run data modify entity @s data.gomoku.win append value 313
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:293,s1:273,s2:253,s3:233,s4:213,s5:193,s6:173,s7:153,s8:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:333,s1:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:331,s1:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:295,s1:277,s2:259,s3:241,s4:223,s5:205,s6:187,s7:169,s8:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[313]} run data modify entity @s data.gomoku.win append value 313
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:331,s1:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:295,s1:277,s2:259,s3:241,s4:223,s5:205,s6:187,s7:169,s8:151}
