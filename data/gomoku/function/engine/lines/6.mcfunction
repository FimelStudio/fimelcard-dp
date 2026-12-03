execute unless score #b6 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:5,s1:4,s2:3,s3:2,s4:1,s5:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:7,s1:8,s2:9,s3:10,s4:11,s5:12,s6:13,s7:14,s8:15,s9:16,s10:17,s11:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[6]} run data modify entity @s data.gomoku.win append value 6
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:5,s1:4,s2:3,s3:2,s4:1,s5:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:7,s1:8,s2:9,s3:10,s4:11,s5:12,s6:13,s7:14,s8:15,s9:16,s10:17,s11:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:25,s1:44,s2:63,s3:82,s4:101,s5:120,s6:139,s7:158,s8:177,s9:196,s10:215,s11:234,s12:253,s13:272,s14:291,s15:310,s16:329,s17:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[6]} run data modify entity @s data.gomoku.win append value 6
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:25,s1:44,s2:63,s3:82,s4:101,s5:120,s6:139,s7:158,s8:177,s9:196,s10:215,s11:234,s12:253,s13:272,s14:291,s15:310,s16:329,s17:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:26,s1:46,s2:66,s3:86,s4:106,s5:126,s6:146,s7:166,s8:186,s9:206,s10:226,s11:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[6]} run data modify entity @s data.gomoku.win append value 6
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:26,s1:46,s2:66,s3:86,s4:106,s5:126,s6:146,s7:166,s8:186,s9:206,s10:226,s11:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:24,s1:42,s2:60,s3:78,s4:96,s5:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[6]} run data modify entity @s data.gomoku.win append value 6
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:24,s1:42,s2:60,s3:78,s4:96,s5:114}
