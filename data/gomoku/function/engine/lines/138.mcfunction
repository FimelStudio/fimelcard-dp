execute unless score #b138 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:137,s1:136,s2:135,s3:134,s4:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:139,s1:140,s2:141,s3:142,s4:143,s5:144,s6:145,s7:146,s8:147,s9:148,s10:149,s11:150,s12:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[138]} run data modify entity @s data.gomoku.win append value 138
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:137,s1:136,s2:135,s3:134,s4:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:139,s1:140,s2:141,s3:142,s4:143,s5:144,s6:145,s7:146,s8:147,s9:148,s10:149,s11:150,s12:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:119,s1:100,s2:81,s3:62,s4:43,s5:24,s6:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:157,s1:176,s2:195,s3:214,s4:233,s5:252,s6:271,s7:290,s8:309,s9:328,s10:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[138]} run data modify entity @s data.gomoku.win append value 138
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:119,s1:100,s2:81,s3:62,s4:43,s5:24,s6:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:157,s1:176,s2:195,s3:214,s4:233,s5:252,s6:271,s7:290,s8:309,s9:328,s10:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:118,s1:98,s2:78,s3:58,s4:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:158,s1:178,s2:198,s3:218,s4:238,s5:258,s6:278,s7:298,s8:318,s9:338,s10:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[138]} run data modify entity @s data.gomoku.win append value 138
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:118,s1:98,s2:78,s3:58,s4:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:158,s1:178,s2:198,s3:218,s4:238,s5:258,s6:278,s7:298,s8:318,s9:338,s10:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:156,s1:174,s2:192,s3:210,s4:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:120,s1:102,s2:84,s3:66,s4:48,s5:30,s6:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[138]} run data modify entity @s data.gomoku.win append value 138
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:156,s1:174,s2:192,s3:210,s4:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:120,s1:102,s2:84,s3:66,s4:48,s5:30,s6:12}
