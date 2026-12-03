execute unless score #b177 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:176,s1:175,s2:174,s3:173,s4:172,s5:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:178,s1:179,s2:180,s3:181,s4:182,s5:183,s6:184,s7:185,s8:186,s9:187,s10:188,s11:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[177]} run data modify entity @s data.gomoku.win append value 177
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:176,s1:175,s2:174,s3:173,s4:172,s5:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:178,s1:179,s2:180,s3:181,s4:182,s5:183,s6:184,s7:185,s8:186,s9:187,s10:188,s11:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:158,s1:139,s2:120,s3:101,s4:82,s5:63,s6:44,s7:25,s8:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:196,s1:215,s2:234,s3:253,s4:272,s5:291,s6:310,s7:329,s8:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[177]} run data modify entity @s data.gomoku.win append value 177
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:158,s1:139,s2:120,s3:101,s4:82,s5:63,s6:44,s7:25,s8:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:196,s1:215,s2:234,s3:253,s4:272,s5:291,s6:310,s7:329,s8:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:157,s1:137,s2:117,s3:97,s4:77,s5:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:197,s1:217,s2:237,s3:257,s4:277,s5:297,s6:317,s7:337,s8:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[177]} run data modify entity @s data.gomoku.win append value 177
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:157,s1:137,s2:117,s3:97,s4:77,s5:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:197,s1:217,s2:237,s3:257,s4:277,s5:297,s6:317,s7:337,s8:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:195,s1:213,s2:231,s3:249,s4:267,s5:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:159,s1:141,s2:123,s3:105,s4:87,s5:69,s6:51,s7:33,s8:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[177]} run data modify entity @s data.gomoku.win append value 177
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:195,s1:213,s2:231,s3:249,s4:267,s5:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:159,s1:141,s2:123,s3:105,s4:87,s5:69,s6:51,s7:33,s8:15}
