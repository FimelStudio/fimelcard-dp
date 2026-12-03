execute unless score #b202 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:201,s1:200,s2:199,s3:198,s4:197,s5:196,s6:195,s7:194,s8:193,s9:192,s10:191,s11:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:203,s1:204,s2:205,s3:206,s4:207,s5:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[202]} run data modify entity @s data.gomoku.win append value 202
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:201,s1:200,s2:199,s3:198,s4:197,s5:196,s6:195,s7:194,s8:193,s9:192,s10:191,s11:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:203,s1:204,s2:205,s3:206,s4:207,s5:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:183,s1:164,s2:145,s3:126,s4:107,s5:88,s6:69,s7:50,s8:31,s9:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:221,s1:240,s2:259,s3:278,s4:297,s5:316,s6:335,s7:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[202]} run data modify entity @s data.gomoku.win append value 202
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:183,s1:164,s2:145,s3:126,s4:107,s5:88,s6:69,s7:50,s8:31,s9:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:221,s1:240,s2:259,s3:278,s4:297,s5:316,s6:335,s7:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:182,s1:162,s2:142,s3:122,s4:102,s5:82,s6:62,s7:42,s8:22,s9:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:222,s1:242,s2:262,s3:282,s4:302,s5:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[202]} run data modify entity @s data.gomoku.win append value 202
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:182,s1:162,s2:142,s3:122,s4:102,s5:82,s6:62,s7:42,s8:22,s9:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:222,s1:242,s2:262,s3:282,s4:302,s5:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:220,s1:238,s2:256,s3:274,s4:292,s5:310,s6:328,s7:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:184,s1:166,s2:148,s3:130,s4:112,s5:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[202]} run data modify entity @s data.gomoku.win append value 202
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:220,s1:238,s2:256,s3:274,s4:292,s5:310,s6:328,s7:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:184,s1:166,s2:148,s3:130,s4:112,s5:94}
