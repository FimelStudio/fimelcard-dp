execute unless score #b164 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:163,s1:162,s2:161,s3:160,s4:159,s5:158,s6:157,s7:156,s8:155,s9:154,s10:153,s11:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:165,s1:166,s2:167,s3:168,s4:169,s5:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[164]} run data modify entity @s data.gomoku.win append value 164
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:163,s1:162,s2:161,s3:160,s4:159,s5:158,s6:157,s7:156,s8:155,s9:154,s10:153,s11:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:165,s1:166,s2:167,s3:168,s4:169,s5:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:145,s1:126,s2:107,s3:88,s4:69,s5:50,s6:31,s7:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:183,s1:202,s2:221,s3:240,s4:259,s5:278,s6:297,s7:316,s8:335,s9:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[164]} run data modify entity @s data.gomoku.win append value 164
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:145,s1:126,s2:107,s3:88,s4:69,s5:50,s6:31,s7:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:183,s1:202,s2:221,s3:240,s4:259,s5:278,s6:297,s7:316,s8:335,s9:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:144,s1:124,s2:104,s3:84,s4:64,s5:44,s6:24,s7:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:184,s1:204,s2:224,s3:244,s4:264,s5:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[164]} run data modify entity @s data.gomoku.win append value 164
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:144,s1:124,s2:104,s3:84,s4:64,s5:44,s6:24,s7:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:184,s1:204,s2:224,s3:244,s4:264,s5:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:182,s1:200,s2:218,s3:236,s4:254,s5:272,s6:290,s7:308,s8:326,s9:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:146,s1:128,s2:110,s3:92,s4:74,s5:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[164]} run data modify entity @s data.gomoku.win append value 164
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:182,s1:200,s2:218,s3:236,s4:254,s5:272,s6:290,s7:308,s8:326,s9:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:146,s1:128,s2:110,s3:92,s4:74,s5:56}
