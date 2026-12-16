execute unless score #b168 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:167,s1:166,s2:165,s3:164,s4:163,s5:162,s6:161,s7:160,s8:159,s9:158,s10:157,s11:156,s12:155,s13:154,s14:153,s15:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:169,s1:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[168]} run data modify entity @s data.gomoku.win append value 168
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:167,s1:166,s2:165,s3:164,s4:163,s5:162,s6:161,s7:160,s8:159,s9:158,s10:157,s11:156,s12:155,s13:154,s14:153,s15:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:169,s1:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:149,s1:130,s2:111,s3:92,s4:73,s5:54,s6:35,s7:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:187,s1:206,s2:225,s3:244,s4:263,s5:282,s6:301,s7:320,s8:339,s9:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[168]} run data modify entity @s data.gomoku.win append value 168
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:149,s1:130,s2:111,s3:92,s4:73,s5:54,s6:35,s7:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:187,s1:206,s2:225,s3:244,s4:263,s5:282,s6:301,s7:320,s8:339,s9:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:148,s1:128,s2:108,s3:88,s4:68,s5:48,s6:28,s7:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:188,s1:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[168]} run data modify entity @s data.gomoku.win append value 168
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:148,s1:128,s2:108,s3:88,s4:68,s5:48,s6:28,s7:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:188,s1:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:186,s1:204,s2:222,s3:240,s4:258,s5:276,s6:294,s7:312,s8:330,s9:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:150,s1:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[168]} run data modify entity @s data.gomoku.win append value 168
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:186,s1:204,s2:222,s3:240,s4:258,s5:276,s6:294,s7:312,s8:330,s9:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:150,s1:132}
