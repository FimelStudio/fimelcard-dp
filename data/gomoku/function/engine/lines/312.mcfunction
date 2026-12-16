execute unless score #b312 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:311,s1:310,s2:309,s3:308,s4:307,s5:306,s6:305,s7:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:313,s1:314,s2:315,s3:316,s4:317,s5:318,s6:319,s7:320,s8:321,s9:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[312]} run data modify entity @s data.gomoku.win append value 312
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:311,s1:310,s2:309,s3:308,s4:307,s5:306,s6:305,s7:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:313,s1:314,s2:315,s3:316,s4:317,s5:318,s6:319,s7:320,s8:321,s9:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:293,s1:274,s2:255,s3:236,s4:217,s5:198,s6:179,s7:160,s8:141,s9:122,s10:103,s11:84,s12:65,s13:46,s14:27,s15:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:331,s1:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[312]} run data modify entity @s data.gomoku.win append value 312
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:293,s1:274,s2:255,s3:236,s4:217,s5:198,s6:179,s7:160,s8:141,s9:122,s10:103,s11:84,s12:65,s13:46,s14:27,s15:8}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:331,s1:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:292,s1:272,s2:252,s3:232,s4:212,s5:192,s6:172,s7:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:332,s1:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[312]} run data modify entity @s data.gomoku.win append value 312
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:292,s1:272,s2:252,s3:232,s4:212,s5:192,s6:172,s7:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:332,s1:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:330,s1:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:294,s1:276,s2:258,s3:240,s4:222,s5:204,s6:186,s7:168,s8:150,s9:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[312]} run data modify entity @s data.gomoku.win append value 312
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:330,s1:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:294,s1:276,s2:258,s3:240,s4:222,s5:204,s6:186,s7:168,s8:150,s9:132}
