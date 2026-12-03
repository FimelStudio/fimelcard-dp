execute unless score #b302 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:301,s1:300,s2:299,s3:298,s4:297,s5:296,s6:295,s7:294,s8:293,s9:292,s10:291,s11:290,s12:289,s13:288,s14:287,s15:286,s16:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[302]} run data modify entity @s data.gomoku.win append value 302
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:301,s1:300,s2:299,s3:298,s4:297,s5:296,s6:295,s7:294,s8:293,s9:292,s10:291,s11:290,s12:289,s13:288,s14:287,s15:286,s16:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:283,s1:264,s2:245,s3:226,s4:207,s5:188,s6:169,s7:150,s8:131,s9:112,s10:93,s11:74,s12:55,s13:36,s14:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:321,s1:340,s2:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[302]} run data modify entity @s data.gomoku.win append value 302
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:283,s1:264,s2:245,s3:226,s4:207,s5:188,s6:169,s7:150,s8:131,s9:112,s10:93,s11:74,s12:55,s13:36,s14:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:321,s1:340,s2:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:282,s1:262,s2:242,s3:222,s4:202,s5:182,s6:162,s7:142,s8:122,s9:102,s10:82,s11:62,s12:42,s13:22,s14:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[302]} run data modify entity @s data.gomoku.win append value 302
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:282,s1:262,s2:242,s3:222,s4:202,s5:182,s6:162,s7:142,s8:122,s9:102,s10:82,s11:62,s12:42,s13:22,s14:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:320,s1:338,s2:356}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[302]} run data modify entity @s data.gomoku.win append value 302
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:320,s1:338,s2:356}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:284}
