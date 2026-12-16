execute unless score #b91 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:90,s1:89,s2:88,s3:87,s4:86,s5:85,s6:84,s7:83,s8:82,s9:81,s10:80,s11:79,s12:78,s13:77,s14:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:92,s1:93,s2:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[91]} run data modify entity @s data.gomoku.win append value 91
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:90,s1:89,s2:88,s3:87,s4:86,s5:85,s6:84,s7:83,s8:82,s9:81,s10:80,s11:79,s12:78,s13:77,s14:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:92,s1:93,s2:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:72,s1:53,s2:34,s3:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:110,s1:129,s2:148,s3:167,s4:186,s5:205,s6:224,s7:243,s8:262,s9:281,s10:300,s11:319,s12:338,s13:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[91]} run data modify entity @s data.gomoku.win append value 91
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:72,s1:53,s2:34,s3:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:110,s1:129,s2:148,s3:167,s4:186,s5:205,s6:224,s7:243,s8:262,s9:281,s10:300,s11:319,s12:338,s13:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:71,s1:51,s2:31,s3:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:111,s1:131,s2:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[91]} run data modify entity @s data.gomoku.win append value 91
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:71,s1:51,s2:31,s3:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:111,s1:131,s2:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:109,s1:127,s2:145,s3:163,s4:181,s5:199,s6:217,s7:235,s8:253,s9:271,s10:289,s11:307,s12:325,s13:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:73,s1:55,s2:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[91]} run data modify entity @s data.gomoku.win append value 91
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:109,s1:127,s2:145,s3:163,s4:181,s5:199,s6:217,s7:235,s8:253,s9:271,s10:289,s11:307,s12:325,s13:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:73,s1:55,s2:37}
