execute unless score #b280 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:279,s1:278,s2:277,s3:276,s4:275,s5:274,s6:273,s7:272,s8:271,s9:270,s10:269,s11:268,s12:267,s13:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:281,s1:282,s2:283,s3:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[280]} run data modify entity @s data.gomoku.win append value 280
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:279,s1:278,s2:277,s3:276,s4:275,s5:274,s6:273,s7:272,s8:271,s9:270,s10:269,s11:268,s12:267,s13:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:281,s1:282,s2:283,s3:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:261,s1:242,s2:223,s3:204,s4:185,s5:166,s6:147,s7:128,s8:109,s9:90,s10:71,s11:52,s12:33,s13:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:299,s1:318,s2:337,s3:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[280]} run data modify entity @s data.gomoku.win append value 280
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:261,s1:242,s2:223,s3:204,s4:185,s5:166,s6:147,s7:128,s8:109,s9:90,s10:71,s11:52,s12:33,s13:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:299,s1:318,s2:337,s3:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:260,s1:240,s2:220,s3:200,s4:180,s5:160,s6:140,s7:120,s8:100,s9:80,s10:60,s11:40,s12:20,s13:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:300,s1:320,s2:340,s3:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[280]} run data modify entity @s data.gomoku.win append value 280
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:260,s1:240,s2:220,s3:200,s4:180,s5:160,s6:140,s7:120,s8:100,s9:80,s10:60,s11:40,s12:20,s13:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:300,s1:320,s2:340,s3:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:298,s1:316,s2:334,s3:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:262,s1:244,s2:226,s3:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[280]} run data modify entity @s data.gomoku.win append value 280
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:298,s1:316,s2:334,s3:352}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:262,s1:244,s2:226,s3:208}
