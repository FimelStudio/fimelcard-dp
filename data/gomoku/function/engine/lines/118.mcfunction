execute unless score #b118 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:117,s1:116,s2:115,s3:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:119,s1:120,s2:121,s3:122,s4:123,s5:124,s6:125,s7:126,s8:127,s9:128,s10:129,s11:130,s12:131,s13:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[118]} run data modify entity @s data.gomoku.win append value 118
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:117,s1:116,s2:115,s3:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:119,s1:120,s2:121,s3:122,s4:123,s5:124,s6:125,s7:126,s8:127,s9:128,s10:129,s11:130,s12:131,s13:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:99,s1:80,s2:61,s3:42,s4:23,s5:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:137,s1:156,s2:175,s3:194,s4:213,s5:232,s6:251,s7:270,s8:289,s9:308,s10:327,s11:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[118]} run data modify entity @s data.gomoku.win append value 118
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:99,s1:80,s2:61,s3:42,s4:23,s5:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:137,s1:156,s2:175,s3:194,s4:213,s5:232,s6:251,s7:270,s8:289,s9:308,s10:327,s11:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:98,s1:78,s2:58,s3:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:138,s1:158,s2:178,s3:198,s4:218,s5:238,s6:258,s7:278,s8:298,s9:318,s10:338,s11:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[118]} run data modify entity @s data.gomoku.win append value 118
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:98,s1:78,s2:58,s3:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:138,s1:158,s2:178,s3:198,s4:218,s5:238,s6:258,s7:278,s8:298,s9:318,s10:338,s11:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:136,s1:154,s2:172,s3:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:100,s1:82,s2:64,s3:46,s4:28,s5:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[118]} run data modify entity @s data.gomoku.win append value 118
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:136,s1:154,s2:172,s3:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:100,s1:82,s2:64,s3:46,s4:28,s5:10}
