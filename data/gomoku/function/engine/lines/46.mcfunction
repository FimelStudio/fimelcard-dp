execute unless score #b46 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:45,s1:44,s2:43,s3:42,s4:41,s5:40,s6:39,s7:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:47,s1:48,s2:49,s3:50,s4:51,s5:52,s6:53,s7:54,s8:55,s9:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[46]} run data modify entity @s data.gomoku.win append value 46
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:45,s1:44,s2:43,s3:42,s4:41,s5:40,s6:39,s7:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:47,s1:48,s2:49,s3:50,s4:51,s5:52,s6:53,s7:54,s8:55,s9:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:27,s1:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:65,s1:84,s2:103,s3:122,s4:141,s5:160,s6:179,s7:198,s8:217,s9:236,s10:255,s11:274,s12:293,s13:312,s14:331,s15:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[46]} run data modify entity @s data.gomoku.win append value 46
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:27,s1:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:65,s1:84,s2:103,s3:122,s4:141,s5:160,s6:179,s7:198,s8:217,s9:236,s10:255,s11:274,s12:293,s13:312,s14:331,s15:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:26,s1:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:66,s1:86,s2:106,s3:126,s4:146,s5:166,s6:186,s7:206,s8:226,s9:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[46]} run data modify entity @s data.gomoku.win append value 46
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:26,s1:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:66,s1:86,s2:106,s3:126,s4:146,s5:166,s6:186,s7:206,s8:226,s9:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:64,s1:82,s2:100,s3:118,s4:136,s5:154,s6:172,s7:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:28,s1:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[46]} run data modify entity @s data.gomoku.win append value 46
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:64,s1:82,s2:100,s3:118,s4:136,s5:154,s6:172,s7:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:28,s1:10}
