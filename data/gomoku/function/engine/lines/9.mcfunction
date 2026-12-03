execute unless score #b9 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:8,s1:7,s2:6,s3:5,s4:4,s5:3,s6:2,s7:1,s8:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:10,s1:11,s2:12,s3:13,s4:14,s5:15,s6:16,s7:17,s8:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[9]} run data modify entity @s data.gomoku.win append value 9
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:8,s1:7,s2:6,s3:5,s4:4,s5:3,s6:2,s7:1,s8:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:10,s1:11,s2:12,s3:13,s4:14,s5:15,s6:16,s7:17,s8:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:28,s1:47,s2:66,s3:85,s4:104,s5:123,s6:142,s7:161,s8:180,s9:199,s10:218,s11:237,s12:256,s13:275,s14:294,s15:313,s16:332,s17:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[9]} run data modify entity @s data.gomoku.win append value 9
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:28,s1:47,s2:66,s3:85,s4:104,s5:123,s6:142,s7:161,s8:180,s9:199,s10:218,s11:237,s12:256,s13:275,s14:294,s15:313,s16:332,s17:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:29,s1:49,s2:69,s3:89,s4:109,s5:129,s6:149,s7:169,s8:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[9]} run data modify entity @s data.gomoku.win append value 9
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:29,s1:49,s2:69,s3:89,s4:109,s5:129,s6:149,s7:169,s8:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:27,s1:45,s2:63,s3:81,s4:99,s5:117,s6:135,s7:153,s8:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[9]} run data modify entity @s data.gomoku.win append value 9
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:27,s1:45,s2:63,s3:81,s4:99,s5:117,s6:135,s7:153,s8:171}
