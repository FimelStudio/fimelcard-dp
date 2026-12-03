execute unless score #b162 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:161,s1:160,s2:159,s3:158,s4:157,s5:156,s6:155,s7:154,s8:153,s9:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:163,s1:164,s2:165,s3:166,s4:167,s5:168,s6:169,s7:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[162]} run data modify entity @s data.gomoku.win append value 162
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:161,s1:160,s2:159,s3:158,s4:157,s5:156,s6:155,s7:154,s8:153,s9:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:163,s1:164,s2:165,s3:166,s4:167,s5:168,s6:169,s7:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:143,s1:124,s2:105,s3:86,s4:67,s5:48,s6:29,s7:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:181,s1:200,s2:219,s3:238,s4:257,s5:276,s6:295,s7:314,s8:333,s9:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[162]} run data modify entity @s data.gomoku.win append value 162
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:143,s1:124,s2:105,s3:86,s4:67,s5:48,s6:29,s7:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:181,s1:200,s2:219,s3:238,s4:257,s5:276,s6:295,s7:314,s8:333,s9:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:142,s1:122,s2:102,s3:82,s4:62,s5:42,s6:22,s7:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:182,s1:202,s2:222,s3:242,s4:262,s5:282,s6:302,s7:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[162]} run data modify entity @s data.gomoku.win append value 162
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:142,s1:122,s2:102,s3:82,s4:62,s5:42,s6:22,s7:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:182,s1:202,s2:222,s3:242,s4:262,s5:282,s6:302,s7:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:180,s1:198,s2:216,s3:234,s4:252,s5:270,s6:288,s7:306,s8:324,s9:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:144,s1:126,s2:108,s3:90,s4:72,s5:54,s6:36,s7:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[162]} run data modify entity @s data.gomoku.win append value 162
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:180,s1:198,s2:216,s3:234,s4:252,s5:270,s6:288,s7:306,s8:324,s9:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:144,s1:126,s2:108,s3:90,s4:72,s5:54,s6:36,s7:18}
