execute unless score #b72 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:71,s1:70,s2:69,s3:68,s4:67,s5:66,s6:65,s7:64,s8:63,s9:62,s10:61,s11:60,s12:59,s13:58,s14:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:73,s1:74,s2:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[72]} run data modify entity @s data.gomoku.win append value 72
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:71,s1:70,s2:69,s3:68,s4:67,s5:66,s6:65,s7:64,s8:63,s9:62,s10:61,s11:60,s12:59,s13:58,s14:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:73,s1:74,s2:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:53,s1:34,s2:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:91,s1:110,s2:129,s3:148,s4:167,s5:186,s6:205,s7:224,s8:243,s9:262,s10:281,s11:300,s12:319,s13:338,s14:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[72]} run data modify entity @s data.gomoku.win append value 72
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:53,s1:34,s2:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:91,s1:110,s2:129,s3:148,s4:167,s5:186,s6:205,s7:224,s8:243,s9:262,s10:281,s11:300,s12:319,s13:338,s14:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:52,s1:32,s2:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:92,s1:112,s2:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[72]} run data modify entity @s data.gomoku.win append value 72
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:52,s1:32,s2:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:92,s1:112,s2:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:90,s1:108,s2:126,s3:144,s4:162,s5:180,s6:198,s7:216,s8:234,s9:252,s10:270,s11:288,s12:306,s13:324,s14:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:54,s1:36,s2:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[72]} run data modify entity @s data.gomoku.win append value 72
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:90,s1:108,s2:126,s3:144,s4:162,s5:180,s6:198,s7:216,s8:234,s9:252,s10:270,s11:288,s12:306,s13:324,s14:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:54,s1:36,s2:18}
