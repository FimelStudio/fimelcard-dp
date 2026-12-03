execute unless score #b21 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:20,s1:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:22,s1:23,s2:24,s3:25,s4:26,s5:27,s6:28,s7:29,s8:30,s9:31,s10:32,s11:33,s12:34,s13:35,s14:36,s15:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[21]} run data modify entity @s data.gomoku.win append value 21
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:20,s1:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:22,s1:23,s2:24,s3:25,s4:26,s5:27,s6:28,s7:29,s8:30,s9:31,s10:32,s11:33,s12:34,s13:35,s14:36,s15:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:40,s1:59,s2:78,s3:97,s4:116,s5:135,s6:154,s7:173,s8:192,s9:211,s10:230,s11:249,s12:268,s13:287,s14:306,s15:325,s16:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[21]} run data modify entity @s data.gomoku.win append value 21
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:40,s1:59,s2:78,s3:97,s4:116,s5:135,s6:154,s7:173,s8:192,s9:211,s10:230,s11:249,s12:268,s13:287,s14:306,s15:325,s16:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:41,s1:61,s2:81,s3:101,s4:121,s5:141,s6:161,s7:181,s8:201,s9:221,s10:241,s11:261,s12:281,s13:301,s14:321,s15:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[21]} run data modify entity @s data.gomoku.win append value 21
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:41,s1:61,s2:81,s3:101,s4:121,s5:141,s6:161,s7:181,s8:201,s9:221,s10:241,s11:261,s12:281,s13:301,s14:321,s15:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:39,s1:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:3}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[21]} run data modify entity @s data.gomoku.win append value 21
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:39,s1:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:3}
