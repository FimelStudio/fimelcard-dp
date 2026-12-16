execute unless score #b15 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:14,s1:13,s2:12,s3:11,s4:10,s5:9,s6:8,s7:7,s8:6,s9:5,s10:4,s11:3,s12:2,s13:1,s14:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:16,s1:17,s2:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[15]} run data modify entity @s data.gomoku.win append value 15
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:14,s1:13,s2:12,s3:11,s4:10,s5:9,s6:8,s7:7,s8:6,s9:5,s10:4,s11:3,s12:2,s13:1,s14:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:16,s1:17,s2:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:34,s1:53,s2:72,s3:91,s4:110,s5:129,s6:148,s7:167,s8:186,s9:205,s10:224,s11:243,s12:262,s13:281,s14:300,s15:319,s16:338,s17:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[15]} run data modify entity @s data.gomoku.win append value 15
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:34,s1:53,s2:72,s3:91,s4:110,s5:129,s6:148,s7:167,s8:186,s9:205,s10:224,s11:243,s12:262,s13:281,s14:300,s15:319,s16:338,s17:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:35,s1:55,s2:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[15]} run data modify entity @s data.gomoku.win append value 15
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:35,s1:55,s2:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:33,s1:51,s2:69,s3:87,s4:105,s5:123,s6:141,s7:159,s8:177,s9:195,s10:213,s11:231,s12:249,s13:267,s14:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[15]} run data modify entity @s data.gomoku.win append value 15
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:33,s1:51,s2:69,s3:87,s4:105,s5:123,s6:141,s7:159,s8:177,s9:195,s10:213,s11:231,s12:249,s13:267,s14:285}
