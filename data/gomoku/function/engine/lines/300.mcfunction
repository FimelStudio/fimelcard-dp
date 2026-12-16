execute unless score #b300 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:299,s1:298,s2:297,s3:296,s4:295,s5:294,s6:293,s7:292,s8:291,s9:290,s10:289,s11:288,s12:287,s13:286,s14:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:301,s1:302,s2:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[300]} run data modify entity @s data.gomoku.win append value 300
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:299,s1:298,s2:297,s3:296,s4:295,s5:294,s6:293,s7:292,s8:291,s9:290,s10:289,s11:288,s12:287,s13:286,s14:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:301,s1:302,s2:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:281,s1:262,s2:243,s3:224,s4:205,s5:186,s6:167,s7:148,s8:129,s9:110,s10:91,s11:72,s12:53,s13:34,s14:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:319,s1:338,s2:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[300]} run data modify entity @s data.gomoku.win append value 300
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:281,s1:262,s2:243,s3:224,s4:205,s5:186,s6:167,s7:148,s8:129,s9:110,s10:91,s11:72,s12:53,s13:34,s14:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:319,s1:338,s2:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:280,s1:260,s2:240,s3:220,s4:200,s5:180,s6:160,s7:140,s8:120,s9:100,s10:80,s11:60,s12:40,s13:20,s14:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:320,s1:340,s2:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[300]} run data modify entity @s data.gomoku.win append value 300
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:280,s1:260,s2:240,s3:220,s4:200,s5:180,s6:160,s7:140,s8:120,s9:100,s10:80,s11:60,s12:40,s13:20,s14:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:320,s1:340,s2:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:318,s1:336,s2:354}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:282,s1:264,s2:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[300]} run data modify entity @s data.gomoku.win append value 300
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:318,s1:336,s2:354}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:282,s1:264,s2:246}
