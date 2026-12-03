execute unless score #b155 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:154,s1:153,s2:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:156,s1:157,s2:158,s3:159,s4:160,s5:161,s6:162,s7:163,s8:164,s9:165,s10:166,s11:167,s12:168,s13:169,s14:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[155]} run data modify entity @s data.gomoku.win append value 155
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:154,s1:153,s2:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:156,s1:157,s2:158,s3:159,s4:160,s5:161,s6:162,s7:163,s8:164,s9:165,s10:166,s11:167,s12:168,s13:169,s14:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:136,s1:117,s2:98,s3:79,s4:60,s5:41,s6:22,s7:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:174,s1:193,s2:212,s3:231,s4:250,s5:269,s6:288,s7:307,s8:326,s9:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[155]} run data modify entity @s data.gomoku.win append value 155
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:136,s1:117,s2:98,s3:79,s4:60,s5:41,s6:22,s7:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:174,s1:193,s2:212,s3:231,s4:250,s5:269,s6:288,s7:307,s8:326,s9:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:135,s1:115,s2:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:175,s1:195,s2:215,s3:235,s4:255,s5:275,s6:295,s7:315,s8:335,s9:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[155]} run data modify entity @s data.gomoku.win append value 155
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:135,s1:115,s2:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:175,s1:195,s2:215,s3:235,s4:255,s5:275,s6:295,s7:315,s8:335,s9:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:173,s1:191,s2:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:137,s1:119,s2:101,s3:83,s4:65,s5:47,s6:29,s7:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[155]} run data modify entity @s data.gomoku.win append value 155
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:173,s1:191,s2:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:137,s1:119,s2:101,s3:83,s4:65,s5:47,s6:29,s7:11}
