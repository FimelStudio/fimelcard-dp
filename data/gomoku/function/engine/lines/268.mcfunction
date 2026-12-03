execute unless score #b268 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:267,s1:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:269,s1:270,s2:271,s3:272,s4:273,s5:274,s6:275,s7:276,s8:277,s9:278,s10:279,s11:280,s12:281,s13:282,s14:283,s15:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[268]} run data modify entity @s data.gomoku.win append value 268
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:267,s1:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:269,s1:270,s2:271,s3:272,s4:273,s5:274,s6:275,s7:276,s8:277,s9:278,s10:279,s11:280,s12:281,s13:282,s14:283,s15:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:249,s1:230,s2:211,s3:192,s4:173,s5:154,s6:135,s7:116,s8:97,s9:78,s10:59,s11:40,s12:21,s13:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:287,s1:306,s2:325,s3:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[268]} run data modify entity @s data.gomoku.win append value 268
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:249,s1:230,s2:211,s3:192,s4:173,s5:154,s6:135,s7:116,s8:97,s9:78,s10:59,s11:40,s12:21,s13:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:287,s1:306,s2:325,s3:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:248,s1:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:288,s1:308,s2:328,s3:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[268]} run data modify entity @s data.gomoku.win append value 268
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:248,s1:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:288,s1:308,s2:328,s3:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:286,s1:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:250,s1:232,s2:214,s3:196,s4:178,s5:160,s6:142,s7:124,s8:106,s9:88,s10:70,s11:52,s12:34,s13:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[268]} run data modify entity @s data.gomoku.win append value 268
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:286,s1:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:250,s1:232,s2:214,s3:196,s4:178,s5:160,s6:142,s7:124,s8:106,s9:88,s10:70,s11:52,s12:34,s13:16}
