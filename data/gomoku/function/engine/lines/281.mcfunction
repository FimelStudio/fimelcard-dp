execute unless score #b281 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:280,s1:279,s2:278,s3:277,s4:276,s5:275,s6:274,s7:273,s8:272,s9:271,s10:270,s11:269,s12:268,s13:267,s14:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:282,s1:283,s2:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[281]} run data modify entity @s data.gomoku.win append value 281
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:280,s1:279,s2:278,s3:277,s4:276,s5:275,s6:274,s7:273,s8:272,s9:271,s10:270,s11:269,s12:268,s13:267,s14:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:282,s1:283,s2:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:262,s1:243,s2:224,s3:205,s4:186,s5:167,s6:148,s7:129,s8:110,s9:91,s10:72,s11:53,s12:34,s13:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:300,s1:319,s2:338,s3:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[281]} run data modify entity @s data.gomoku.win append value 281
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:262,s1:243,s2:224,s3:205,s4:186,s5:167,s6:148,s7:129,s8:110,s9:91,s10:72,s11:53,s12:34,s13:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:300,s1:319,s2:338,s3:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:261,s1:241,s2:221,s3:201,s4:181,s5:161,s6:141,s7:121,s8:101,s9:81,s10:61,s11:41,s12:21,s13:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:301,s1:321,s2:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[281]} run data modify entity @s data.gomoku.win append value 281
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:261,s1:241,s2:221,s3:201,s4:181,s5:161,s6:141,s7:121,s8:101,s9:81,s10:61,s11:41,s12:21,s13:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:301,s1:321,s2:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:299,s1:317,s2:335,s3:353}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:263,s1:245,s2:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[281]} run data modify entity @s data.gomoku.win append value 281
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:299,s1:317,s2:335,s3:353}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:263,s1:245,s2:227}
