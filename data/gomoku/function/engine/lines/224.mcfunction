execute unless score #b224 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:223,s1:222,s2:221,s3:220,s4:219,s5:218,s6:217,s7:216,s8:215,s9:214,s10:213,s11:212,s12:211,s13:210,s14:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:225,s1:226,s2:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[224]} run data modify entity @s data.gomoku.win append value 224
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:223,s1:222,s2:221,s3:220,s4:219,s5:218,s6:217,s7:216,s8:215,s9:214,s10:213,s11:212,s12:211,s13:210,s14:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:225,s1:226,s2:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:205,s1:186,s2:167,s3:148,s4:129,s5:110,s6:91,s7:72,s8:53,s9:34,s10:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:243,s1:262,s2:281,s3:300,s4:319,s5:338,s6:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[224]} run data modify entity @s data.gomoku.win append value 224
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:205,s1:186,s2:167,s3:148,s4:129,s5:110,s6:91,s7:72,s8:53,s9:34,s10:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:243,s1:262,s2:281,s3:300,s4:319,s5:338,s6:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:204,s1:184,s2:164,s3:144,s4:124,s5:104,s6:84,s7:64,s8:44,s9:24,s10:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:244,s1:264,s2:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[224]} run data modify entity @s data.gomoku.win append value 224
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:204,s1:184,s2:164,s3:144,s4:124,s5:104,s6:84,s7:64,s8:44,s9:24,s10:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:244,s1:264,s2:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:242,s1:260,s2:278,s3:296,s4:314,s5:332,s6:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:206,s1:188,s2:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[224]} run data modify entity @s data.gomoku.win append value 224
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:242,s1:260,s2:278,s3:296,s4:314,s5:332,s6:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:206,s1:188,s2:170}
