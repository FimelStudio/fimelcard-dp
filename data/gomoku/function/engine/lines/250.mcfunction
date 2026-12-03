execute unless score #b250 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:249,s1:248,s2:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:251,s1:252,s2:253,s3:254,s4:255,s5:256,s6:257,s7:258,s8:259,s9:260,s10:261,s11:262,s12:263,s13:264,s14:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[250]} run data modify entity @s data.gomoku.win append value 250
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:249,s1:248,s2:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:251,s1:252,s2:253,s3:254,s4:255,s5:256,s6:257,s7:258,s8:259,s9:260,s10:261,s11:262,s12:263,s13:264,s14:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:231,s1:212,s2:193,s3:174,s4:155,s5:136,s6:117,s7:98,s8:79,s9:60,s10:41,s11:22,s12:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:269,s1:288,s2:307,s3:326,s4:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[250]} run data modify entity @s data.gomoku.win append value 250
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:231,s1:212,s2:193,s3:174,s4:155,s5:136,s6:117,s7:98,s8:79,s9:60,s10:41,s11:22,s12:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:269,s1:288,s2:307,s3:326,s4:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:230,s1:210,s2:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:270,s1:290,s2:310,s3:330,s4:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[250]} run data modify entity @s data.gomoku.win append value 250
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:230,s1:210,s2:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:270,s1:290,s2:310,s3:330,s4:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:268,s1:286,s2:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:232,s1:214,s2:196,s3:178,s4:160,s5:142,s6:124,s7:106,s8:88,s9:70,s10:52,s11:34,s12:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[250]} run data modify entity @s data.gomoku.win append value 250
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:268,s1:286,s2:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:232,s1:214,s2:196,s3:178,s4:160,s5:142,s6:124,s7:106,s8:88,s9:70,s10:52,s11:34,s12:16}
