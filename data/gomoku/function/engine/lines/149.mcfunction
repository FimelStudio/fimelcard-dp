execute unless score #b149 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:148,s1:147,s2:146,s3:145,s4:144,s5:143,s6:142,s7:141,s8:140,s9:139,s10:138,s11:137,s12:136,s13:135,s14:134,s15:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:150,s1:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[149]} run data modify entity @s data.gomoku.win append value 149
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:148,s1:147,s2:146,s3:145,s4:144,s5:143,s6:142,s7:141,s8:140,s9:139,s10:138,s11:137,s12:136,s13:135,s14:134,s15:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:150,s1:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:130,s1:111,s2:92,s3:73,s4:54,s5:35,s6:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:168,s1:187,s2:206,s3:225,s4:244,s5:263,s6:282,s7:301,s8:320,s9:339,s10:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[149]} run data modify entity @s data.gomoku.win append value 149
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:130,s1:111,s2:92,s3:73,s4:54,s5:35,s6:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:168,s1:187,s2:206,s3:225,s4:244,s5:263,s6:282,s7:301,s8:320,s9:339,s10:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:129,s1:109,s2:89,s3:69,s4:49,s5:29,s6:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:169,s1:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[149]} run data modify entity @s data.gomoku.win append value 149
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:129,s1:109,s2:89,s3:69,s4:49,s5:29,s6:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:169,s1:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:167,s1:185,s2:203,s3:221,s4:239,s5:257,s6:275,s7:293,s8:311,s9:329,s10:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:131,s1:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[149]} run data modify entity @s data.gomoku.win append value 149
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:167,s1:185,s2:203,s3:221,s4:239,s5:257,s6:275,s7:293,s8:311,s9:329,s10:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:131,s1:113}
