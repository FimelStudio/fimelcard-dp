execute unless score #b206 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:205,s1:204,s2:203,s3:202,s4:201,s5:200,s6:199,s7:198,s8:197,s9:196,s10:195,s11:194,s12:193,s13:192,s14:191,s15:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:207,s1:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[206]} run data modify entity @s data.gomoku.win append value 206
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:205,s1:204,s2:203,s3:202,s4:201,s5:200,s6:199,s7:198,s8:197,s9:196,s10:195,s11:194,s12:193,s13:192,s14:191,s15:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:207,s1:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:187,s1:168,s2:149,s3:130,s4:111,s5:92,s6:73,s7:54,s8:35,s9:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:225,s1:244,s2:263,s3:282,s4:301,s5:320,s6:339,s7:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[206]} run data modify entity @s data.gomoku.win append value 206
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:187,s1:168,s2:149,s3:130,s4:111,s5:92,s6:73,s7:54,s8:35,s9:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:225,s1:244,s2:263,s3:282,s4:301,s5:320,s6:339,s7:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:186,s1:166,s2:146,s3:126,s4:106,s5:86,s6:66,s7:46,s8:26,s9:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:226,s1:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[206]} run data modify entity @s data.gomoku.win append value 206
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:186,s1:166,s2:146,s3:126,s4:106,s5:86,s6:66,s7:46,s8:26,s9:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:226,s1:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:224,s1:242,s2:260,s3:278,s4:296,s5:314,s6:332,s7:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:188,s1:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[206]} run data modify entity @s data.gomoku.win append value 206
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:224,s1:242,s2:260,s3:278,s4:296,s5:314,s6:332,s7:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:188,s1:170}
