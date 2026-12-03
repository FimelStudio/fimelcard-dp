execute unless score #b318 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:317,s1:316,s2:315,s3:314,s4:313,s5:312,s6:311,s7:310,s8:309,s9:308,s10:307,s11:306,s12:305,s13:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:319,s1:320,s2:321,s3:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[318]} run data modify entity @s data.gomoku.win append value 318
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:317,s1:316,s2:315,s3:314,s4:313,s5:312,s6:311,s7:310,s8:309,s9:308,s10:307,s11:306,s12:305,s13:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:319,s1:320,s2:321,s3:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:299,s1:280,s2:261,s3:242,s4:223,s5:204,s6:185,s7:166,s8:147,s9:128,s10:109,s11:90,s12:71,s13:52,s14:33,s15:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:337,s1:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[318]} run data modify entity @s data.gomoku.win append value 318
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:299,s1:280,s2:261,s3:242,s4:223,s5:204,s6:185,s7:166,s8:147,s9:128,s10:109,s11:90,s12:71,s13:52,s14:33,s15:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:337,s1:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:298,s1:278,s2:258,s3:238,s4:218,s5:198,s6:178,s7:158,s8:138,s9:118,s10:98,s11:78,s12:58,s13:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:338,s1:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[318]} run data modify entity @s data.gomoku.win append value 318
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:298,s1:278,s2:258,s3:238,s4:218,s5:198,s6:178,s7:158,s8:138,s9:118,s10:98,s11:78,s12:58,s13:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:338,s1:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:336,s1:354}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:300,s1:282,s2:264,s3:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[318]} run data modify entity @s data.gomoku.win append value 318
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:336,s1:354}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:300,s1:282,s2:264,s3:246}
