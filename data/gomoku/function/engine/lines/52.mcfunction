execute unless score #b52 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:51,s1:50,s2:49,s3:48,s4:47,s5:46,s6:45,s7:44,s8:43,s9:42,s10:41,s11:40,s12:39,s13:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:53,s1:54,s2:55,s3:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[52]} run data modify entity @s data.gomoku.win append value 52
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:51,s1:50,s2:49,s3:48,s4:47,s5:46,s6:45,s7:44,s8:43,s9:42,s10:41,s11:40,s12:39,s13:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:53,s1:54,s2:55,s3:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:33,s1:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:71,s1:90,s2:109,s3:128,s4:147,s5:166,s6:185,s7:204,s8:223,s9:242,s10:261,s11:280,s12:299,s13:318,s14:337,s15:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[52]} run data modify entity @s data.gomoku.win append value 52
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:33,s1:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:71,s1:90,s2:109,s3:128,s4:147,s5:166,s6:185,s7:204,s8:223,s9:242,s10:261,s11:280,s12:299,s13:318,s14:337,s15:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:32,s1:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:72,s1:92,s2:112,s3:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[52]} run data modify entity @s data.gomoku.win append value 52
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:32,s1:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:72,s1:92,s2:112,s3:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:70,s1:88,s2:106,s3:124,s4:142,s5:160,s6:178,s7:196,s8:214,s9:232,s10:250,s11:268,s12:286,s13:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:34,s1:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[52]} run data modify entity @s data.gomoku.win append value 52
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:70,s1:88,s2:106,s3:124,s4:142,s5:160,s6:178,s7:196,s8:214,s9:232,s10:250,s11:268,s12:286,s13:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:34,s1:16}
