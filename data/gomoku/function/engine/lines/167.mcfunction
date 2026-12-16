execute unless score #b167 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:166,s1:165,s2:164,s3:163,s4:162,s5:161,s6:160,s7:159,s8:158,s9:157,s10:156,s11:155,s12:154,s13:153,s14:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:168,s1:169,s2:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[167]} run data modify entity @s data.gomoku.win append value 167
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:166,s1:165,s2:164,s3:163,s4:162,s5:161,s6:160,s7:159,s8:158,s9:157,s10:156,s11:155,s12:154,s13:153,s14:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:168,s1:169,s2:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:148,s1:129,s2:110,s3:91,s4:72,s5:53,s6:34,s7:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:186,s1:205,s2:224,s3:243,s4:262,s5:281,s6:300,s7:319,s8:338,s9:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[167]} run data modify entity @s data.gomoku.win append value 167
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:148,s1:129,s2:110,s3:91,s4:72,s5:53,s6:34,s7:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:186,s1:205,s2:224,s3:243,s4:262,s5:281,s6:300,s7:319,s8:338,s9:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:147,s1:127,s2:107,s3:87,s4:67,s5:47,s6:27,s7:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:187,s1:207,s2:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[167]} run data modify entity @s data.gomoku.win append value 167
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:147,s1:127,s2:107,s3:87,s4:67,s5:47,s6:27,s7:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:187,s1:207,s2:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:185,s1:203,s2:221,s3:239,s4:257,s5:275,s6:293,s7:311,s8:329,s9:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:149,s1:131,s2:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[167]} run data modify entity @s data.gomoku.win append value 167
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:185,s1:203,s2:221,s3:239,s4:257,s5:275,s6:293,s7:311,s8:329,s9:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:149,s1:131,s2:113}
