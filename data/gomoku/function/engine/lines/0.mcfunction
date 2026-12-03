execute unless score #b0 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:1,s1:2,s2:3,s3:4,s4:5,s5:6,s6:7,s7:8,s8:9,s9:10,s10:11,s11:12,s12:13,s13:14,s14:15,s15:16,s16:17,s17:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[0]} run data modify entity @s data.gomoku.win append value 0
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:1,s1:2,s2:3,s3:4,s4:5,s5:6,s6:7,s7:8,s8:9,s9:10,s10:11,s11:12,s12:13,s13:14,s14:15,s15:16,s16:17,s17:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:19,s1:38,s2:57,s3:76,s4:95,s5:114,s6:133,s7:152,s8:171,s9:190,s10:209,s11:228,s12:247,s13:266,s14:285,s15:304,s16:323,s17:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[0]} run data modify entity @s data.gomoku.win append value 0
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:19,s1:38,s2:57,s3:76,s4:95,s5:114,s6:133,s7:152,s8:171,s9:190,s10:209,s11:228,s12:247,s13:266,s14:285,s15:304,s16:323,s17:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:20,s1:40,s2:60,s3:80,s4:100,s5:120,s6:140,s7:160,s8:180,s9:200,s10:220,s11:240,s12:260,s13:280,s14:300,s15:320,s16:340,s17:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[0]} run data modify entity @s data.gomoku.win append value 0
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:20,s1:40,s2:60,s3:80,s4:100,s5:120,s6:140,s7:160,s8:180,s9:200,s10:220,s11:240,s12:260,s13:280,s14:300,s15:320,s16:340,s17:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[0]} run data modify entity @s data.gomoku.win append value 0
