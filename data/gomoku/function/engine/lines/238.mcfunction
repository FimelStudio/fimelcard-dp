execute unless score #b238 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:237,s1:236,s2:235,s3:234,s4:233,s5:232,s6:231,s7:230,s8:229,s9:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:239,s1:240,s2:241,s3:242,s4:243,s5:244,s6:245,s7:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[238]} run data modify entity @s data.gomoku.win append value 238
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:237,s1:236,s2:235,s3:234,s4:233,s5:232,s6:231,s7:230,s8:229,s9:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:239,s1:240,s2:241,s3:242,s4:243,s5:244,s6:245,s7:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:219,s1:200,s2:181,s3:162,s4:143,s5:124,s6:105,s7:86,s8:67,s9:48,s10:29,s11:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:257,s1:276,s2:295,s3:314,s4:333,s5:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[238]} run data modify entity @s data.gomoku.win append value 238
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:219,s1:200,s2:181,s3:162,s4:143,s5:124,s6:105,s7:86,s8:67,s9:48,s10:29,s11:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:257,s1:276,s2:295,s3:314,s4:333,s5:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:218,s1:198,s2:178,s3:158,s4:138,s5:118,s6:98,s7:78,s8:58,s9:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:258,s1:278,s2:298,s3:318,s4:338,s5:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[238]} run data modify entity @s data.gomoku.win append value 238
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:218,s1:198,s2:178,s3:158,s4:138,s5:118,s6:98,s7:78,s8:58,s9:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:258,s1:278,s2:298,s3:318,s4:338,s5:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:256,s1:274,s2:292,s3:310,s4:328,s5:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:220,s1:202,s2:184,s3:166,s4:148,s5:130,s6:112,s7:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[238]} run data modify entity @s data.gomoku.win append value 238
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:256,s1:274,s2:292,s3:310,s4:328,s5:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:220,s1:202,s2:184,s3:166,s4:148,s5:130,s6:112,s7:94}
