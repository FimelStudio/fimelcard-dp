execute unless score #b270 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:269,s1:268,s2:267,s3:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:271,s1:272,s2:273,s3:274,s4:275,s5:276,s6:277,s7:278,s8:279,s9:280,s10:281,s11:282,s12:283,s13:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[270]} run data modify entity @s data.gomoku.win append value 270
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:269,s1:268,s2:267,s3:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:271,s1:272,s2:273,s3:274,s4:275,s5:276,s6:277,s7:278,s8:279,s9:280,s10:281,s11:282,s12:283,s13:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:251,s1:232,s2:213,s3:194,s4:175,s5:156,s6:137,s7:118,s8:99,s9:80,s10:61,s11:42,s12:23,s13:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:289,s1:308,s2:327,s3:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[270]} run data modify entity @s data.gomoku.win append value 270
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:251,s1:232,s2:213,s3:194,s4:175,s5:156,s6:137,s7:118,s8:99,s9:80,s10:61,s11:42,s12:23,s13:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:289,s1:308,s2:327,s3:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:250,s1:230,s2:210,s3:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:290,s1:310,s2:330,s3:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[270]} run data modify entity @s data.gomoku.win append value 270
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:250,s1:230,s2:210,s3:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:290,s1:310,s2:330,s3:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:288,s1:306,s2:324,s3:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:252,s1:234,s2:216,s3:198,s4:180,s5:162,s6:144,s7:126,s8:108,s9:90,s10:72,s11:54,s12:36,s13:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[270]} run data modify entity @s data.gomoku.win append value 270
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:288,s1:306,s2:324,s3:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:252,s1:234,s2:216,s3:198,s4:180,s5:162,s6:144,s7:126,s8:108,s9:90,s10:72,s11:54,s12:36,s13:18}
