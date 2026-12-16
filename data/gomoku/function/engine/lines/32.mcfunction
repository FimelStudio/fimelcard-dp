execute unless score #b32 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:31,s1:30,s2:29,s3:28,s4:27,s5:26,s6:25,s7:24,s8:23,s9:22,s10:21,s11:20,s12:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:33,s1:34,s2:35,s3:36,s4:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[32]} run data modify entity @s data.gomoku.win append value 32
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:31,s1:30,s2:29,s3:28,s4:27,s5:26,s6:25,s7:24,s8:23,s9:22,s10:21,s11:20,s12:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:33,s1:34,s2:35,s3:36,s4:37}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:51,s1:70,s2:89,s3:108,s4:127,s5:146,s6:165,s7:184,s8:203,s9:222,s10:241,s11:260,s12:279,s13:298,s14:317,s15:336,s16:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[32]} run data modify entity @s data.gomoku.win append value 32
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:51,s1:70,s2:89,s3:108,s4:127,s5:146,s6:165,s7:184,s8:203,s9:222,s10:241,s11:260,s12:279,s13:298,s14:317,s15:336,s16:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:52,s1:72,s2:92,s3:112,s4:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[32]} run data modify entity @s data.gomoku.win append value 32
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:52,s1:72,s2:92,s3:112,s4:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:50,s1:68,s2:86,s3:104,s4:122,s5:140,s6:158,s7:176,s8:194,s9:212,s10:230,s11:248,s12:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[32]} run data modify entity @s data.gomoku.win append value 32
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:50,s1:68,s2:86,s3:104,s4:122,s5:140,s6:158,s7:176,s8:194,s9:212,s10:230,s11:248,s12:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:14}
