execute unless score #b40 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:39,s1:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:41,s1:42,s2:43,s3:44,s4:45,s5:46,s6:47,s7:48,s8:49,s9:50,s10:51,s11:52,s12:53,s13:54,s14:55,s15:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[40]} run data modify entity @s data.gomoku.win append value 40
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:39,s1:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:41,s1:42,s2:43,s3:44,s4:45,s5:46,s6:47,s7:48,s8:49,s9:50,s10:51,s11:52,s12:53,s13:54,s14:55,s15:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:21,s1:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:59,s1:78,s2:97,s3:116,s4:135,s5:154,s6:173,s7:192,s8:211,s9:230,s10:249,s11:268,s12:287,s13:306,s14:325,s15:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[40]} run data modify entity @s data.gomoku.win append value 40
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:21,s1:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:59,s1:78,s2:97,s3:116,s4:135,s5:154,s6:173,s7:192,s8:211,s9:230,s10:249,s11:268,s12:287,s13:306,s14:325,s15:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:20,s1:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:60,s1:80,s2:100,s3:120,s4:140,s5:160,s6:180,s7:200,s8:220,s9:240,s10:260,s11:280,s12:300,s13:320,s14:340,s15:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[40]} run data modify entity @s data.gomoku.win append value 40
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:20,s1:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:60,s1:80,s2:100,s3:120,s4:140,s5:160,s6:180,s7:200,s8:220,s9:240,s10:260,s11:280,s12:300,s13:320,s14:340,s15:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:58,s1:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:22,s1:4}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[40]} run data modify entity @s data.gomoku.win append value 40
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:58,s1:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:22,s1:4}
