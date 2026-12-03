execute unless score #b298 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:297,s1:296,s2:295,s3:294,s4:293,s5:292,s6:291,s7:290,s8:289,s9:288,s10:287,s11:286,s12:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:299,s1:300,s2:301,s3:302,s4:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[298]} run data modify entity @s data.gomoku.win append value 298
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:297,s1:296,s2:295,s3:294,s4:293,s5:292,s6:291,s7:290,s8:289,s9:288,s10:287,s11:286,s12:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:299,s1:300,s2:301,s3:302,s4:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:279,s1:260,s2:241,s3:222,s4:203,s5:184,s6:165,s7:146,s8:127,s9:108,s10:89,s11:70,s12:51,s13:32,s14:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:317,s1:336,s2:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[298]} run data modify entity @s data.gomoku.win append value 298
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:279,s1:260,s2:241,s3:222,s4:203,s5:184,s6:165,s7:146,s8:127,s9:108,s10:89,s11:70,s12:51,s13:32,s14:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:317,s1:336,s2:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:278,s1:258,s2:238,s3:218,s4:198,s5:178,s6:158,s7:138,s8:118,s9:98,s10:78,s11:58,s12:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:318,s1:338,s2:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[298]} run data modify entity @s data.gomoku.win append value 298
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:278,s1:258,s2:238,s3:218,s4:198,s5:178,s6:158,s7:138,s8:118,s9:98,s10:78,s11:58,s12:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:318,s1:338,s2:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:316,s1:334,s2:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:280,s1:262,s2:244,s3:226,s4:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[298]} run data modify entity @s data.gomoku.win append value 298
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:316,s1:334,s2:352}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:280,s1:262,s2:244,s3:226,s4:208}
