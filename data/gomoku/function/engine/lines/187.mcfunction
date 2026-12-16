execute unless score #b187 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:186,s1:185,s2:184,s3:183,s4:182,s5:181,s6:180,s7:179,s8:178,s9:177,s10:176,s11:175,s12:174,s13:173,s14:172,s15:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:188,s1:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[187]} run data modify entity @s data.gomoku.win append value 187
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:186,s1:185,s2:184,s3:183,s4:182,s5:181,s6:180,s7:179,s8:178,s9:177,s10:176,s11:175,s12:174,s13:173,s14:172,s15:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:188,s1:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:168,s1:149,s2:130,s3:111,s4:92,s5:73,s6:54,s7:35,s8:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:206,s1:225,s2:244,s3:263,s4:282,s5:301,s6:320,s7:339,s8:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[187]} run data modify entity @s data.gomoku.win append value 187
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:168,s1:149,s2:130,s3:111,s4:92,s5:73,s6:54,s7:35,s8:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:206,s1:225,s2:244,s3:263,s4:282,s5:301,s6:320,s7:339,s8:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:167,s1:147,s2:127,s3:107,s4:87,s5:67,s6:47,s7:27,s8:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:207,s1:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[187]} run data modify entity @s data.gomoku.win append value 187
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:167,s1:147,s2:127,s3:107,s4:87,s5:67,s6:47,s7:27,s8:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:207,s1:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:205,s1:223,s2:241,s3:259,s4:277,s5:295,s6:313,s7:331,s8:349}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:169,s1:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[187]} run data modify entity @s data.gomoku.win append value 187
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:205,s1:223,s2:241,s3:259,s4:277,s5:295,s6:313,s7:331,s8:349}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:169,s1:151}
