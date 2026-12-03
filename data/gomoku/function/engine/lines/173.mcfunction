execute unless score #b173 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:172,s1:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:174,s1:175,s2:176,s3:177,s4:178,s5:179,s6:180,s7:181,s8:182,s9:183,s10:184,s11:185,s12:186,s13:187,s14:188,s15:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[173]} run data modify entity @s data.gomoku.win append value 173
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:172,s1:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:174,s1:175,s2:176,s3:177,s4:178,s5:179,s6:180,s7:181,s8:182,s9:183,s10:184,s11:185,s12:186,s13:187,s14:188,s15:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:154,s1:135,s2:116,s3:97,s4:78,s5:59,s6:40,s7:21,s8:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:192,s1:211,s2:230,s3:249,s4:268,s5:287,s6:306,s7:325,s8:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[173]} run data modify entity @s data.gomoku.win append value 173
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:154,s1:135,s2:116,s3:97,s4:78,s5:59,s6:40,s7:21,s8:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:192,s1:211,s2:230,s3:249,s4:268,s5:287,s6:306,s7:325,s8:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:153,s1:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:193,s1:213,s2:233,s3:253,s4:273,s5:293,s6:313,s7:333,s8:353}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[173]} run data modify entity @s data.gomoku.win append value 173
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:153,s1:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:193,s1:213,s2:233,s3:253,s4:273,s5:293,s6:313,s7:333,s8:353}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:191,s1:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:155,s1:137,s2:119,s3:101,s4:83,s5:65,s6:47,s7:29,s8:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[173]} run data modify entity @s data.gomoku.win append value 173
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:191,s1:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:155,s1:137,s2:119,s3:101,s4:83,s5:65,s6:47,s7:29,s8:11}
