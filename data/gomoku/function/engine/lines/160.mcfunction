execute unless score #b160 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:159,s1:158,s2:157,s3:156,s4:155,s5:154,s6:153,s7:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:161,s1:162,s2:163,s3:164,s4:165,s5:166,s6:167,s7:168,s8:169,s9:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[160]} run data modify entity @s data.gomoku.win append value 160
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:159,s1:158,s2:157,s3:156,s4:155,s5:154,s6:153,s7:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:161,s1:162,s2:163,s3:164,s4:165,s5:166,s6:167,s7:168,s8:169,s9:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:141,s1:122,s2:103,s3:84,s4:65,s5:46,s6:27,s7:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:179,s1:198,s2:217,s3:236,s4:255,s5:274,s6:293,s7:312,s8:331,s9:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[160]} run data modify entity @s data.gomoku.win append value 160
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:141,s1:122,s2:103,s3:84,s4:65,s5:46,s6:27,s7:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:179,s1:198,s2:217,s3:236,s4:255,s5:274,s6:293,s7:312,s8:331,s9:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:140,s1:120,s2:100,s3:80,s4:60,s5:40,s6:20,s7:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:180,s1:200,s2:220,s3:240,s4:260,s5:280,s6:300,s7:320,s8:340,s9:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[160]} run data modify entity @s data.gomoku.win append value 160
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:140,s1:120,s2:100,s3:80,s4:60,s5:40,s6:20,s7:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:180,s1:200,s2:220,s3:240,s4:260,s5:280,s6:300,s7:320,s8:340,s9:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:178,s1:196,s2:214,s3:232,s4:250,s5:268,s6:286,s7:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:142,s1:124,s2:106,s3:88,s4:70,s5:52,s6:34,s7:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[160]} run data modify entity @s data.gomoku.win append value 160
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:178,s1:196,s2:214,s3:232,s4:250,s5:268,s6:286,s7:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:142,s1:124,s2:106,s3:88,s4:70,s5:52,s6:34,s7:16}
