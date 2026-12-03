execute unless score #b27 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:26,s1:25,s2:24,s3:23,s4:22,s5:21,s6:20,s7:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:28,s1:29,s2:30,s3:31,s4:32,s5:33,s6:34,s7:35,s8:36,s9:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[27]} run data modify entity @s data.gomoku.win append value 27
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:26,s1:25,s2:24,s3:23,s4:22,s5:21,s6:20,s7:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:28,s1:29,s2:30,s3:31,s4:32,s5:33,s6:34,s7:35,s8:36,s9:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:46,s1:65,s2:84,s3:103,s4:122,s5:141,s6:160,s7:179,s8:198,s9:217,s10:236,s11:255,s12:274,s13:293,s14:312,s15:331,s16:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[27]} run data modify entity @s data.gomoku.win append value 27
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:46,s1:65,s2:84,s3:103,s4:122,s5:141,s6:160,s7:179,s8:198,s9:217,s10:236,s11:255,s12:274,s13:293,s14:312,s15:331,s16:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:47,s1:67,s2:87,s3:107,s4:127,s5:147,s6:167,s7:187,s8:207,s9:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[27]} run data modify entity @s data.gomoku.win append value 27
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:47,s1:67,s2:87,s3:107,s4:127,s5:147,s6:167,s7:187,s8:207,s9:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:45,s1:63,s2:81,s3:99,s4:117,s5:135,s6:153,s7:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[27]} run data modify entity @s data.gomoku.win append value 27
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:45,s1:63,s2:81,s3:99,s4:117,s5:135,s6:153,s7:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:9}
