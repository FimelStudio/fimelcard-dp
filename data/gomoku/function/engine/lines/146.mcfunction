execute unless score #b146 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:145,s1:144,s2:143,s3:142,s4:141,s5:140,s6:139,s7:138,s8:137,s9:136,s10:135,s11:134,s12:133}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:147,s1:148,s2:149,s3:150,s4:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[146]} run data modify entity @s data.gomoku.win append value 146
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:145,s1:144,s2:143,s3:142,s4:141,s5:140,s6:139,s7:138,s8:137,s9:136,s10:135,s11:134,s12:133}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:147,s1:148,s2:149,s3:150,s4:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:127,s1:108,s2:89,s3:70,s4:51,s5:32,s6:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:165,s1:184,s2:203,s3:222,s4:241,s5:260,s6:279,s7:298,s8:317,s9:336,s10:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[146]} run data modify entity @s data.gomoku.win append value 146
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:127,s1:108,s2:89,s3:70,s4:51,s5:32,s6:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:165,s1:184,s2:203,s3:222,s4:241,s5:260,s6:279,s7:298,s8:317,s9:336,s10:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:126,s1:106,s2:86,s3:66,s4:46,s5:26,s6:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:166,s1:186,s2:206,s3:226,s4:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[146]} run data modify entity @s data.gomoku.win append value 146
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:126,s1:106,s2:86,s3:66,s4:46,s5:26,s6:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:166,s1:186,s2:206,s3:226,s4:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:164,s1:182,s2:200,s3:218,s4:236,s5:254,s6:272,s7:290,s8:308,s9:326,s10:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:128,s1:110,s2:92,s3:74,s4:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[146]} run data modify entity @s data.gomoku.win append value 146
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:164,s1:182,s2:200,s3:218,s4:236,s5:254,s6:272,s7:290,s8:308,s9:326,s10:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:128,s1:110,s2:92,s3:74,s4:56}
