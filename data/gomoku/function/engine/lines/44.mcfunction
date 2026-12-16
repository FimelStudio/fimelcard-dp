execute unless score #b44 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:43,s1:42,s2:41,s3:40,s4:39,s5:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:45,s1:46,s2:47,s3:48,s4:49,s5:50,s6:51,s7:52,s8:53,s9:54,s10:55,s11:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[44]} run data modify entity @s data.gomoku.win append value 44
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:43,s1:42,s2:41,s3:40,s4:39,s5:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:45,s1:46,s2:47,s3:48,s4:49,s5:50,s6:51,s7:52,s8:53,s9:54,s10:55,s11:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:25,s1:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:63,s1:82,s2:101,s3:120,s4:139,s5:158,s6:177,s7:196,s8:215,s9:234,s10:253,s11:272,s12:291,s13:310,s14:329,s15:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[44]} run data modify entity @s data.gomoku.win append value 44
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:25,s1:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:63,s1:82,s2:101,s3:120,s4:139,s5:158,s6:177,s7:196,s8:215,s9:234,s10:253,s11:272,s12:291,s13:310,s14:329,s15:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:24,s1:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:64,s1:84,s2:104,s3:124,s4:144,s5:164,s6:184,s7:204,s8:224,s9:244,s10:264,s11:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[44]} run data modify entity @s data.gomoku.win append value 44
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:24,s1:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:64,s1:84,s2:104,s3:124,s4:144,s5:164,s6:184,s7:204,s8:224,s9:244,s10:264,s11:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:62,s1:80,s2:98,s3:116,s4:134,s5:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:26,s1:8}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[44]} run data modify entity @s data.gomoku.win append value 44
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:62,s1:80,s2:98,s3:116,s4:134,s5:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:26,s1:8}
