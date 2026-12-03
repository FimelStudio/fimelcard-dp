execute unless score #b274 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:273,s1:272,s2:271,s3:270,s4:269,s5:268,s6:267,s7:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:275,s1:276,s2:277,s3:278,s4:279,s5:280,s6:281,s7:282,s8:283,s9:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[274]} run data modify entity @s data.gomoku.win append value 274
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:273,s1:272,s2:271,s3:270,s4:269,s5:268,s6:267,s7:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:275,s1:276,s2:277,s3:278,s4:279,s5:280,s6:281,s7:282,s8:283,s9:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:255,s1:236,s2:217,s3:198,s4:179,s5:160,s6:141,s7:122,s8:103,s9:84,s10:65,s11:46,s12:27,s13:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:293,s1:312,s2:331,s3:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[274]} run data modify entity @s data.gomoku.win append value 274
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:255,s1:236,s2:217,s3:198,s4:179,s5:160,s6:141,s7:122,s8:103,s9:84,s10:65,s11:46,s12:27,s13:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:293,s1:312,s2:331,s3:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:254,s1:234,s2:214,s3:194,s4:174,s5:154,s6:134,s7:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:294,s1:314,s2:334,s3:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[274]} run data modify entity @s data.gomoku.win append value 274
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:254,s1:234,s2:214,s3:194,s4:174,s5:154,s6:134,s7:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:294,s1:314,s2:334,s3:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:292,s1:310,s2:328,s3:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:256,s1:238,s2:220,s3:202,s4:184,s5:166,s6:148,s7:130,s8:112,s9:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[274]} run data modify entity @s data.gomoku.win append value 274
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:292,s1:310,s2:328,s3:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:256,s1:238,s2:220,s3:202,s4:184,s5:166,s6:148,s7:130,s8:112,s9:94}
