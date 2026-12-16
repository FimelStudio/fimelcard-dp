execute unless score #b169 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:168,s1:167,s2:166,s3:165,s4:164,s5:163,s6:162,s7:161,s8:160,s9:159,s10:158,s11:157,s12:156,s13:155,s14:154,s15:153,s16:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[169]} run data modify entity @s data.gomoku.win append value 169
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:168,s1:167,s2:166,s3:165,s4:164,s5:163,s6:162,s7:161,s8:160,s9:159,s10:158,s11:157,s12:156,s13:155,s14:154,s15:153,s16:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:150,s1:131,s2:112,s3:93,s4:74,s5:55,s6:36,s7:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:188,s1:207,s2:226,s3:245,s4:264,s5:283,s6:302,s7:321,s8:340,s9:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[169]} run data modify entity @s data.gomoku.win append value 169
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:150,s1:131,s2:112,s3:93,s4:74,s5:55,s6:36,s7:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:188,s1:207,s2:226,s3:245,s4:264,s5:283,s6:302,s7:321,s8:340,s9:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:149,s1:129,s2:109,s3:89,s4:69,s5:49,s6:29,s7:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[169]} run data modify entity @s data.gomoku.win append value 169
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:149,s1:129,s2:109,s3:89,s4:69,s5:49,s6:29,s7:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:187,s1:205,s2:223,s3:241,s4:259,s5:277,s6:295,s7:313,s8:331,s9:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[169]} run data modify entity @s data.gomoku.win append value 169
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:187,s1:205,s2:223,s3:241,s4:259,s5:277,s6:295,s7:313,s8:331,s9:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:151}
