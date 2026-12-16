execute unless score #b234 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:233,s1:232,s2:231,s3:230,s4:229,s5:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:235,s1:236,s2:237,s3:238,s4:239,s5:240,s6:241,s7:242,s8:243,s9:244,s10:245,s11:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[234]} run data modify entity @s data.gomoku.win append value 234
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:233,s1:232,s2:231,s3:230,s4:229,s5:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:235,s1:236,s2:237,s3:238,s4:239,s5:240,s6:241,s7:242,s8:243,s9:244,s10:245,s11:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:215,s1:196,s2:177,s3:158,s4:139,s5:120,s6:101,s7:82,s8:63,s9:44,s10:25,s11:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:253,s1:272,s2:291,s3:310,s4:329,s5:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[234]} run data modify entity @s data.gomoku.win append value 234
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:215,s1:196,s2:177,s3:158,s4:139,s5:120,s6:101,s7:82,s8:63,s9:44,s10:25,s11:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:253,s1:272,s2:291,s3:310,s4:329,s5:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:214,s1:194,s2:174,s3:154,s4:134,s5:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:254,s1:274,s2:294,s3:314,s4:334,s5:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[234]} run data modify entity @s data.gomoku.win append value 234
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:214,s1:194,s2:174,s3:154,s4:134,s5:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:254,s1:274,s2:294,s3:314,s4:334,s5:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:252,s1:270,s2:288,s3:306,s4:324,s5:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:216,s1:198,s2:180,s3:162,s4:144,s5:126,s6:108,s7:90,s8:72,s9:54,s10:36,s11:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[234]} run data modify entity @s data.gomoku.win append value 234
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:252,s1:270,s2:288,s3:306,s4:324,s5:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:216,s1:198,s2:180,s3:162,s4:144,s5:126,s6:108,s7:90,s8:72,s9:54,s10:36,s11:18}
