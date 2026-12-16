execute unless score #b246 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:245,s1:244,s2:243,s3:242,s4:241,s5:240,s6:239,s7:238,s8:237,s9:236,s10:235,s11:234,s12:233,s13:232,s14:231,s15:230,s16:229,s17:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[246]} run data modify entity @s data.gomoku.win append value 246
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:245,s1:244,s2:243,s3:242,s4:241,s5:240,s6:239,s7:238,s8:237,s9:236,s10:235,s11:234,s12:233,s13:232,s14:231,s15:230,s16:229,s17:228}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:227,s1:208,s2:189,s3:170,s4:151,s5:132,s6:113,s7:94,s8:75,s9:56,s10:37,s11:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:265,s1:284,s2:303,s3:322,s4:341,s5:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[246]} run data modify entity @s data.gomoku.win append value 246
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:227,s1:208,s2:189,s3:170,s4:151,s5:132,s6:113,s7:94,s8:75,s9:56,s10:37,s11:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:265,s1:284,s2:303,s3:322,s4:341,s5:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:226,s1:206,s2:186,s3:166,s4:146,s5:126,s6:106,s7:86,s8:66,s9:46,s10:26,s11:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[246]} run data modify entity @s data.gomoku.win append value 246
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:226,s1:206,s2:186,s3:166,s4:146,s5:126,s6:106,s7:86,s8:66,s9:46,s10:26,s11:6}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:264,s1:282,s2:300,s3:318,s4:336,s5:354}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[246]} run data modify entity @s data.gomoku.win append value 246
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:264,s1:282,s2:300,s3:318,s4:336,s5:354}
