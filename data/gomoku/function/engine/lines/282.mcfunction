execute unless score #b282 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:281,s1:280,s2:279,s3:278,s4:277,s5:276,s6:275,s7:274,s8:273,s9:272,s10:271,s11:270,s12:269,s13:268,s14:267,s15:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:283,s1:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[282]} run data modify entity @s data.gomoku.win append value 282
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:281,s1:280,s2:279,s3:278,s4:277,s5:276,s6:275,s7:274,s8:273,s9:272,s10:271,s11:270,s12:269,s13:268,s14:267,s15:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:283,s1:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:263,s1:244,s2:225,s3:206,s4:187,s5:168,s6:149,s7:130,s8:111,s9:92,s10:73,s11:54,s12:35,s13:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:301,s1:320,s2:339,s3:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[282]} run data modify entity @s data.gomoku.win append value 282
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:263,s1:244,s2:225,s3:206,s4:187,s5:168,s6:149,s7:130,s8:111,s9:92,s10:73,s11:54,s12:35,s13:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:301,s1:320,s2:339,s3:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:262,s1:242,s2:222,s3:202,s4:182,s5:162,s6:142,s7:122,s8:102,s9:82,s10:62,s11:42,s12:22,s13:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:302,s1:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[282]} run data modify entity @s data.gomoku.win append value 282
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:262,s1:242,s2:222,s3:202,s4:182,s5:162,s6:142,s7:122,s8:102,s9:82,s10:62,s11:42,s12:22,s13:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:302,s1:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:300,s1:318,s2:336,s3:354}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:264,s1:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[282]} run data modify entity @s data.gomoku.win append value 282
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:300,s1:318,s2:336,s3:354}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:264,s1:246}
