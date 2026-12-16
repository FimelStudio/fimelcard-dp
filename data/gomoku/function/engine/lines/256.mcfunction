execute unless score #b256 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:255,s1:254,s2:253,s3:252,s4:251,s5:250,s6:249,s7:248,s8:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:257,s1:258,s2:259,s3:260,s4:261,s5:262,s6:263,s7:264,s8:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[256]} run data modify entity @s data.gomoku.win append value 256
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:255,s1:254,s2:253,s3:252,s4:251,s5:250,s6:249,s7:248,s8:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:257,s1:258,s2:259,s3:260,s4:261,s5:262,s6:263,s7:264,s8:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:237,s1:218,s2:199,s3:180,s4:161,s5:142,s6:123,s7:104,s8:85,s9:66,s10:47,s11:28,s12:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:275,s1:294,s2:313,s3:332,s4:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[256]} run data modify entity @s data.gomoku.win append value 256
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:237,s1:218,s2:199,s3:180,s4:161,s5:142,s6:123,s7:104,s8:85,s9:66,s10:47,s11:28,s12:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:275,s1:294,s2:313,s3:332,s4:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:236,s1:216,s2:196,s3:176,s4:156,s5:136,s6:116,s7:96,s8:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:276,s1:296,s2:316,s3:336,s4:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[256]} run data modify entity @s data.gomoku.win append value 256
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:236,s1:216,s2:196,s3:176,s4:156,s5:136,s6:116,s7:96,s8:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:276,s1:296,s2:316,s3:336,s4:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:274,s1:292,s2:310,s3:328,s4:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:238,s1:220,s2:202,s3:184,s4:166,s5:148,s6:130,s7:112,s8:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[256]} run data modify entity @s data.gomoku.win append value 256
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:274,s1:292,s2:310,s3:328,s4:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:238,s1:220,s2:202,s3:184,s4:166,s5:148,s6:130,s7:112,s8:94}
