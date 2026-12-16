execute unless score #b260 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:259,s1:258,s2:257,s3:256,s4:255,s5:254,s6:253,s7:252,s8:251,s9:250,s10:249,s11:248,s12:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:261,s1:262,s2:263,s3:264,s4:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[260]} run data modify entity @s data.gomoku.win append value 260
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:259,s1:258,s2:257,s3:256,s4:255,s5:254,s6:253,s7:252,s8:251,s9:250,s10:249,s11:248,s12:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:261,s1:262,s2:263,s3:264,s4:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:241,s1:222,s2:203,s3:184,s4:165,s5:146,s6:127,s7:108,s8:89,s9:70,s10:51,s11:32,s12:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:279,s1:298,s2:317,s3:336,s4:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[260]} run data modify entity @s data.gomoku.win append value 260
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:241,s1:222,s2:203,s3:184,s4:165,s5:146,s6:127,s7:108,s8:89,s9:70,s10:51,s11:32,s12:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:279,s1:298,s2:317,s3:336,s4:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:240,s1:220,s2:200,s3:180,s4:160,s5:140,s6:120,s7:100,s8:80,s9:60,s10:40,s11:20,s12:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:280,s1:300,s2:320,s3:340,s4:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[260]} run data modify entity @s data.gomoku.win append value 260
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:240,s1:220,s2:200,s3:180,s4:160,s5:140,s6:120,s7:100,s8:80,s9:60,s10:40,s11:20,s12:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:280,s1:300,s2:320,s3:340,s4:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:278,s1:296,s2:314,s3:332,s4:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:242,s1:224,s2:206,s3:188,s4:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[260]} run data modify entity @s data.gomoku.win append value 260
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:278,s1:296,s2:314,s3:332,s4:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:242,s1:224,s2:206,s3:188,s4:170}
