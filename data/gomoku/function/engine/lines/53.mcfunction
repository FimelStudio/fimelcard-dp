execute unless score #b53 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:52,s1:51,s2:50,s3:49,s4:48,s5:47,s6:46,s7:45,s8:44,s9:43,s10:42,s11:41,s12:40,s13:39,s14:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:54,s1:55,s2:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[53]} run data modify entity @s data.gomoku.win append value 53
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:52,s1:51,s2:50,s3:49,s4:48,s5:47,s6:46,s7:45,s8:44,s9:43,s10:42,s11:41,s12:40,s13:39,s14:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:54,s1:55,s2:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:34,s1:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:72,s1:91,s2:110,s3:129,s4:148,s5:167,s6:186,s7:205,s8:224,s9:243,s10:262,s11:281,s12:300,s13:319,s14:338,s15:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[53]} run data modify entity @s data.gomoku.win append value 53
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:34,s1:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:72,s1:91,s2:110,s3:129,s4:148,s5:167,s6:186,s7:205,s8:224,s9:243,s10:262,s11:281,s12:300,s13:319,s14:338,s15:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:33,s1:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:73,s1:93,s2:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[53]} run data modify entity @s data.gomoku.win append value 53
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:33,s1:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:73,s1:93,s2:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:71,s1:89,s2:107,s3:125,s4:143,s5:161,s6:179,s7:197,s8:215,s9:233,s10:251,s11:269,s12:287,s13:305,s14:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:35,s1:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[53]} run data modify entity @s data.gomoku.win append value 53
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:71,s1:89,s2:107,s3:125,s4:143,s5:161,s6:179,s7:197,s8:215,s9:233,s10:251,s11:269,s12:287,s13:305,s14:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:35,s1:17}
