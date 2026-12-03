execute unless score #b154 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:153,s1:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:155,s1:156,s2:157,s3:158,s4:159,s5:160,s6:161,s7:162,s8:163,s9:164,s10:165,s11:166,s12:167,s13:168,s14:169,s15:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[154]} run data modify entity @s data.gomoku.win append value 154
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:153,s1:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:155,s1:156,s2:157,s3:158,s4:159,s5:160,s6:161,s7:162,s8:163,s9:164,s10:165,s11:166,s12:167,s13:168,s14:169,s15:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:135,s1:116,s2:97,s3:78,s4:59,s5:40,s6:21,s7:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:173,s1:192,s2:211,s3:230,s4:249,s5:268,s6:287,s7:306,s8:325,s9:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[154]} run data modify entity @s data.gomoku.win append value 154
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:135,s1:116,s2:97,s3:78,s4:59,s5:40,s6:21,s7:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:173,s1:192,s2:211,s3:230,s4:249,s5:268,s6:287,s7:306,s8:325,s9:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:134,s1:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:174,s1:194,s2:214,s3:234,s4:254,s5:274,s6:294,s7:314,s8:334,s9:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[154]} run data modify entity @s data.gomoku.win append value 154
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:134,s1:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:174,s1:194,s2:214,s3:234,s4:254,s5:274,s6:294,s7:314,s8:334,s9:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:172,s1:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:136,s1:118,s2:100,s3:82,s4:64,s5:46,s6:28,s7:10}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[154]} run data modify entity @s data.gomoku.win append value 154
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:172,s1:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:136,s1:118,s2:100,s3:82,s4:64,s5:46,s6:28,s7:10}
