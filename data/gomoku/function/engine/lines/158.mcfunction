execute unless score #b158 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:157,s1:156,s2:155,s3:154,s4:153,s5:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:159,s1:160,s2:161,s3:162,s4:163,s5:164,s6:165,s7:166,s8:167,s9:168,s10:169,s11:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[158]} run data modify entity @s data.gomoku.win append value 158
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:157,s1:156,s2:155,s3:154,s4:153,s5:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:159,s1:160,s2:161,s3:162,s4:163,s5:164,s6:165,s7:166,s8:167,s9:168,s10:169,s11:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:139,s1:120,s2:101,s3:82,s4:63,s5:44,s6:25,s7:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:177,s1:196,s2:215,s3:234,s4:253,s5:272,s6:291,s7:310,s8:329,s9:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[158]} run data modify entity @s data.gomoku.win append value 158
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:139,s1:120,s2:101,s3:82,s4:63,s5:44,s6:25,s7:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:177,s1:196,s2:215,s3:234,s4:253,s5:272,s6:291,s7:310,s8:329,s9:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:138,s1:118,s2:98,s3:78,s4:58,s5:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:178,s1:198,s2:218,s3:238,s4:258,s5:278,s6:298,s7:318,s8:338,s9:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[158]} run data modify entity @s data.gomoku.win append value 158
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:138,s1:118,s2:98,s3:78,s4:58,s5:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:178,s1:198,s2:218,s3:238,s4:258,s5:278,s6:298,s7:318,s8:338,s9:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:176,s1:194,s2:212,s3:230,s4:248,s5:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:140,s1:122,s2:104,s3:86,s4:68,s5:50,s6:32,s7:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[158]} run data modify entity @s data.gomoku.win append value 158
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:176,s1:194,s2:212,s3:230,s4:248,s5:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:140,s1:122,s2:104,s3:86,s4:68,s5:50,s6:32,s7:14}
