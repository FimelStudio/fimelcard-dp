execute unless score #b36 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:35,s1:34,s2:33,s3:32,s4:31,s5:30,s6:29,s7:28,s8:27,s9:26,s10:25,s11:24,s12:23,s13:22,s14:21,s15:20,s16:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[36]} run data modify entity @s data.gomoku.win append value 36
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:35,s1:34,s2:33,s3:32,s4:31,s5:30,s6:29,s7:28,s8:27,s9:26,s10:25,s11:24,s12:23,s13:22,s14:21,s15:20,s16:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:55,s1:74,s2:93,s3:112,s4:131,s5:150,s6:169,s7:188,s8:207,s9:226,s10:245,s11:264,s12:283,s13:302,s14:321,s15:340,s16:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[36]} run data modify entity @s data.gomoku.win append value 36
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:55,s1:74,s2:93,s3:112,s4:131,s5:150,s6:169,s7:188,s8:207,s9:226,s10:245,s11:264,s12:283,s13:302,s14:321,s15:340,s16:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[36]} run data modify entity @s data.gomoku.win append value 36
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:54,s1:72,s2:90,s3:108,s4:126,s5:144,s6:162,s7:180,s8:198,s9:216,s10:234,s11:252,s12:270,s13:288,s14:306,s15:324,s16:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[36]} run data modify entity @s data.gomoku.win append value 36
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:54,s1:72,s2:90,s3:108,s4:126,s5:144,s6:162,s7:180,s8:198,s9:216,s10:234,s11:252,s12:270,s13:288,s14:306,s15:324,s16:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:18}
