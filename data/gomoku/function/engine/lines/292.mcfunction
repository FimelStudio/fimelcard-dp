execute unless score #b292 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:291,s1:290,s2:289,s3:288,s4:287,s5:286,s6:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:293,s1:294,s2:295,s3:296,s4:297,s5:298,s6:299,s7:300,s8:301,s9:302,s10:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[292]} run data modify entity @s data.gomoku.win append value 292
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:291,s1:290,s2:289,s3:288,s4:287,s5:286,s6:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:293,s1:294,s2:295,s3:296,s4:297,s5:298,s6:299,s7:300,s8:301,s9:302,s10:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:273,s1:254,s2:235,s3:216,s4:197,s5:178,s6:159,s7:140,s8:121,s9:102,s10:83,s11:64,s12:45,s13:26,s14:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:311,s1:330,s2:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[292]} run data modify entity @s data.gomoku.win append value 292
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:273,s1:254,s2:235,s3:216,s4:197,s5:178,s6:159,s7:140,s8:121,s9:102,s10:83,s11:64,s12:45,s13:26,s14:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:311,s1:330,s2:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:272,s1:252,s2:232,s3:212,s4:192,s5:172,s6:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:312,s1:332,s2:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[292]} run data modify entity @s data.gomoku.win append value 292
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:272,s1:252,s2:232,s3:212,s4:192,s5:172,s6:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:312,s1:332,s2:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:310,s1:328,s2:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:274,s1:256,s2:238,s3:220,s4:202,s5:184,s6:166,s7:148,s8:130,s9:112,s10:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[292]} run data modify entity @s data.gomoku.win append value 292
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:310,s1:328,s2:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:274,s1:256,s2:238,s3:220,s4:202,s5:184,s6:166,s7:148,s8:130,s9:112,s10:94}
