execute unless score #b314 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:313,s1:312,s2:311,s3:310,s4:309,s5:308,s6:307,s7:306,s8:305,s9:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:315,s1:316,s2:317,s3:318,s4:319,s5:320,s6:321,s7:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[314]} run data modify entity @s data.gomoku.win append value 314
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:313,s1:312,s2:311,s3:310,s4:309,s5:308,s6:307,s7:306,s8:305,s9:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:315,s1:316,s2:317,s3:318,s4:319,s5:320,s6:321,s7:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:295,s1:276,s2:257,s3:238,s4:219,s5:200,s6:181,s7:162,s8:143,s9:124,s10:105,s11:86,s12:67,s13:48,s14:29,s15:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:333,s1:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[314]} run data modify entity @s data.gomoku.win append value 314
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:295,s1:276,s2:257,s3:238,s4:219,s5:200,s6:181,s7:162,s8:143,s9:124,s10:105,s11:86,s12:67,s13:48,s14:29,s15:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:333,s1:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:294,s1:274,s2:254,s3:234,s4:214,s5:194,s6:174,s7:154,s8:134,s9:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:334,s1:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[314]} run data modify entity @s data.gomoku.win append value 314
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:294,s1:274,s2:254,s3:234,s4:214,s5:194,s6:174,s7:154,s8:134,s9:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:334,s1:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:332,s1:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:296,s1:278,s2:260,s3:242,s4:224,s5:206,s6:188,s7:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[314]} run data modify entity @s data.gomoku.win append value 314
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:332,s1:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:296,s1:278,s2:260,s3:242,s4:224,s5:206,s6:188,s7:170}
