execute unless score #b231 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:230,s1:229,s2:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:232,s1:233,s2:234,s3:235,s4:236,s5:237,s6:238,s7:239,s8:240,s9:241,s10:242,s11:243,s12:244,s13:245,s14:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[231]} run data modify entity @s data.gomoku.win append value 231
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:230,s1:229,s2:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:232,s1:233,s2:234,s3:235,s4:236,s5:237,s6:238,s7:239,s8:240,s9:241,s10:242,s11:243,s12:244,s13:245,s14:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:212,s1:193,s2:174,s3:155,s4:136,s5:117,s6:98,s7:79,s8:60,s9:41,s10:22,s11:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:250,s1:269,s2:288,s3:307,s4:326,s5:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[231]} run data modify entity @s data.gomoku.win append value 231
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:212,s1:193,s2:174,s3:155,s4:136,s5:117,s6:98,s7:79,s8:60,s9:41,s10:22,s11:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:250,s1:269,s2:288,s3:307,s4:326,s5:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:211,s1:191,s2:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:251,s1:271,s2:291,s3:311,s4:331,s5:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[231]} run data modify entity @s data.gomoku.win append value 231
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:211,s1:191,s2:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:251,s1:271,s2:291,s3:311,s4:331,s5:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:249,s1:267,s2:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:213,s1:195,s2:177,s3:159,s4:141,s5:123,s6:105,s7:87,s8:69,s9:51,s10:33,s11:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[231]} run data modify entity @s data.gomoku.win append value 231
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:249,s1:267,s2:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:213,s1:195,s2:177,s3:159,s4:141,s5:123,s6:105,s7:87,s8:69,s9:51,s10:33,s11:15}
