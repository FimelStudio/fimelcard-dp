execute unless score #b242 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:241,s1:240,s2:239,s3:238,s4:237,s5:236,s6:235,s7:234,s8:233,s9:232,s10:231,s11:230,s12:229,s13:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:243,s1:244,s2:245,s3:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[242]} run data modify entity @s data.gomoku.win append value 242
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:241,s1:240,s2:239,s3:238,s4:237,s5:236,s6:235,s7:234,s8:233,s9:232,s10:231,s11:230,s12:229,s13:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:243,s1:244,s2:245,s3:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:223,s1:204,s2:185,s3:166,s4:147,s5:128,s6:109,s7:90,s8:71,s9:52,s10:33,s11:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:261,s1:280,s2:299,s3:318,s4:337,s5:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[242]} run data modify entity @s data.gomoku.win append value 242
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:223,s1:204,s2:185,s3:166,s4:147,s5:128,s6:109,s7:90,s8:71,s9:52,s10:33,s11:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:261,s1:280,s2:299,s3:318,s4:337,s5:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:222,s1:202,s2:182,s3:162,s4:142,s5:122,s6:102,s7:82,s8:62,s9:42,s10:22,s11:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:262,s1:282,s2:302,s3:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[242]} run data modify entity @s data.gomoku.win append value 242
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:222,s1:202,s2:182,s3:162,s4:142,s5:122,s6:102,s7:82,s8:62,s9:42,s10:22,s11:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:262,s1:282,s2:302,s3:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:260,s1:278,s2:296,s3:314,s4:332,s5:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:224,s1:206,s2:188,s3:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[242]} run data modify entity @s data.gomoku.win append value 242
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:260,s1:278,s2:296,s3:314,s4:332,s5:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:224,s1:206,s2:188,s3:170}
