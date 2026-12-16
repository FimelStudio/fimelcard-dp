execute unless score #b7 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:6,s1:5,s2:4,s3:3,s4:2,s5:1,s6:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:8,s1:9,s2:10,s3:11,s4:12,s5:13,s6:14,s7:15,s8:16,s9:17,s10:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[7]} run data modify entity @s data.gomoku.win append value 7
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:6,s1:5,s2:4,s3:3,s4:2,s5:1,s6:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:8,s1:9,s2:10,s3:11,s4:12,s5:13,s6:14,s7:15,s8:16,s9:17,s10:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:26,s1:45,s2:64,s3:83,s4:102,s5:121,s6:140,s7:159,s8:178,s9:197,s10:216,s11:235,s12:254,s13:273,s14:292,s15:311,s16:330,s17:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[7]} run data modify entity @s data.gomoku.win append value 7
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:26,s1:45,s2:64,s3:83,s4:102,s5:121,s6:140,s7:159,s8:178,s9:197,s10:216,s11:235,s12:254,s13:273,s14:292,s15:311,s16:330,s17:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:27,s1:47,s2:67,s3:87,s4:107,s5:127,s6:147,s7:167,s8:187,s9:207,s10:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[7]} run data modify entity @s data.gomoku.win append value 7
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:27,s1:47,s2:67,s3:87,s4:107,s5:127,s6:147,s7:167,s8:187,s9:207,s10:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:25,s1:43,s2:61,s3:79,s4:97,s5:115,s6:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[7]} run data modify entity @s data.gomoku.win append value 7
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:25,s1:43,s2:61,s3:79,s4:97,s5:115,s6:133}
