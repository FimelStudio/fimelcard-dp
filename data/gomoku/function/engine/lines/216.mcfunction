execute unless score #b216 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:215,s1:214,s2:213,s3:212,s4:211,s5:210,s6:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:217,s1:218,s2:219,s3:220,s4:221,s5:222,s6:223,s7:224,s8:225,s9:226,s10:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[216]} run data modify entity @s data.gomoku.win append value 216
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:215,s1:214,s2:213,s3:212,s4:211,s5:210,s6:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:217,s1:218,s2:219,s3:220,s4:221,s5:222,s6:223,s7:224,s8:225,s9:226,s10:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:197,s1:178,s2:159,s3:140,s4:121,s5:102,s6:83,s7:64,s8:45,s9:26,s10:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:235,s1:254,s2:273,s3:292,s4:311,s5:330,s6:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[216]} run data modify entity @s data.gomoku.win append value 216
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:197,s1:178,s2:159,s3:140,s4:121,s5:102,s6:83,s7:64,s8:45,s9:26,s10:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:235,s1:254,s2:273,s3:292,s4:311,s5:330,s6:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:196,s1:176,s2:156,s3:136,s4:116,s5:96,s6:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:236,s1:256,s2:276,s3:296,s4:316,s5:336,s6:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[216]} run data modify entity @s data.gomoku.win append value 216
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:196,s1:176,s2:156,s3:136,s4:116,s5:96,s6:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:236,s1:256,s2:276,s3:296,s4:316,s5:336,s6:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:234,s1:252,s2:270,s3:288,s4:306,s5:324,s6:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:198,s1:180,s2:162,s3:144,s4:126,s5:108,s6:90,s7:72,s8:54,s9:36,s10:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[216]} run data modify entity @s data.gomoku.win append value 216
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:234,s1:252,s2:270,s3:288,s4:306,s5:324,s6:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:198,s1:180,s2:162,s3:144,s4:126,s5:108,s6:90,s7:72,s8:54,s9:36,s10:18}
