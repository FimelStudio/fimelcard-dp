execute unless score #b20 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:21,s1:22,s2:23,s3:24,s4:25,s5:26,s6:27,s7:28,s8:29,s9:30,s10:31,s11:32,s12:33,s13:34,s14:35,s15:36,s16:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[20]} run data modify entity @s data.gomoku.win append value 20
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:21,s1:22,s2:23,s3:24,s4:25,s5:26,s6:27,s7:28,s8:29,s9:30,s10:31,s11:32,s12:33,s13:34,s14:35,s15:36,s16:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:39,s1:58,s2:77,s3:96,s4:115,s5:134,s6:153,s7:172,s8:191,s9:210,s10:229,s11:248,s12:267,s13:286,s14:305,s15:324,s16:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[20]} run data modify entity @s data.gomoku.win append value 20
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:39,s1:58,s2:77,s3:96,s4:115,s5:134,s6:153,s7:172,s8:191,s9:210,s10:229,s11:248,s12:267,s13:286,s14:305,s15:324,s16:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:40,s1:60,s2:80,s3:100,s4:120,s5:140,s6:160,s7:180,s8:200,s9:220,s10:240,s11:260,s12:280,s13:300,s14:320,s15:340,s16:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[20]} run data modify entity @s data.gomoku.win append value 20
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:40,s1:60,s2:80,s3:100,s4:120,s5:140,s6:160,s7:180,s8:200,s9:220,s10:240,s11:260,s12:280,s13:300,s14:320,s15:340,s16:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:2}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[20]} run data modify entity @s data.gomoku.win append value 20
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:2}
