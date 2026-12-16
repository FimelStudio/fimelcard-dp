execute unless score #b170 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:169,s1:168,s2:167,s3:166,s4:165,s5:164,s6:163,s7:162,s8:161,s9:160,s10:159,s11:158,s12:157,s13:156,s14:155,s15:154,s16:153,s17:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[170]} run data modify entity @s data.gomoku.win append value 170
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:169,s1:168,s2:167,s3:166,s4:165,s5:164,s6:163,s7:162,s8:161,s9:160,s10:159,s11:158,s12:157,s13:156,s14:155,s15:154,s16:153,s17:152}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:151,s1:132,s2:113,s3:94,s4:75,s5:56,s6:37,s7:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:189,s1:208,s2:227,s3:246,s4:265,s5:284,s6:303,s7:322,s8:341,s9:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[170]} run data modify entity @s data.gomoku.win append value 170
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:151,s1:132,s2:113,s3:94,s4:75,s5:56,s6:37,s7:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:189,s1:208,s2:227,s3:246,s4:265,s5:284,s6:303,s7:322,s8:341,s9:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:150,s1:130,s2:110,s3:90,s4:70,s5:50,s6:30,s7:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[170]} run data modify entity @s data.gomoku.win append value 170
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:150,s1:130,s2:110,s3:90,s4:70,s5:50,s6:30,s7:10}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:188,s1:206,s2:224,s3:242,s4:260,s5:278,s6:296,s7:314,s8:332,s9:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[170]} run data modify entity @s data.gomoku.win append value 170
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:188,s1:206,s2:224,s3:242,s4:260,s5:278,s6:296,s7:314,s8:332,s9:350}
