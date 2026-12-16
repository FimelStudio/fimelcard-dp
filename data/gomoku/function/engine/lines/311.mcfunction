execute unless score #b311 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:310,s1:309,s2:308,s3:307,s4:306,s5:305,s6:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:312,s1:313,s2:314,s3:315,s4:316,s5:317,s6:318,s7:319,s8:320,s9:321,s10:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[311]} run data modify entity @s data.gomoku.win append value 311
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:310,s1:309,s2:308,s3:307,s4:306,s5:305,s6:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:312,s1:313,s2:314,s3:315,s4:316,s5:317,s6:318,s7:319,s8:320,s9:321,s10:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:292,s1:273,s2:254,s3:235,s4:216,s5:197,s6:178,s7:159,s8:140,s9:121,s10:102,s11:83,s12:64,s13:45,s14:26,s15:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:330,s1:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[311]} run data modify entity @s data.gomoku.win append value 311
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:292,s1:273,s2:254,s3:235,s4:216,s5:197,s6:178,s7:159,s8:140,s9:121,s10:102,s11:83,s12:64,s13:45,s14:26,s15:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:330,s1:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:291,s1:271,s2:251,s3:231,s4:211,s5:191,s6:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:331,s1:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[311]} run data modify entity @s data.gomoku.win append value 311
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:291,s1:271,s2:251,s3:231,s4:211,s5:191,s6:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:331,s1:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:329,s1:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:293,s1:275,s2:257,s3:239,s4:221,s5:203,s6:185,s7:167,s8:149,s9:131,s10:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[311]} run data modify entity @s data.gomoku.win append value 311
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:329,s1:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:293,s1:275,s2:257,s3:239,s4:221,s5:203,s6:185,s7:167,s8:149,s9:131,s10:113}
