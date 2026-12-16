execute unless score #b225 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:224,s1:223,s2:222,s3:221,s4:220,s5:219,s6:218,s7:217,s8:216,s9:215,s10:214,s11:213,s12:212,s13:211,s14:210,s15:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:226,s1:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[225]} run data modify entity @s data.gomoku.win append value 225
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:224,s1:223,s2:222,s3:221,s4:220,s5:219,s6:218,s7:217,s8:216,s9:215,s10:214,s11:213,s12:212,s13:211,s14:210,s15:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:226,s1:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:206,s1:187,s2:168,s3:149,s4:130,s5:111,s6:92,s7:73,s8:54,s9:35,s10:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:244,s1:263,s2:282,s3:301,s4:320,s5:339,s6:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[225]} run data modify entity @s data.gomoku.win append value 225
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:206,s1:187,s2:168,s3:149,s4:130,s5:111,s6:92,s7:73,s8:54,s9:35,s10:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:244,s1:263,s2:282,s3:301,s4:320,s5:339,s6:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:205,s1:185,s2:165,s3:145,s4:125,s5:105,s6:85,s7:65,s8:45,s9:25,s10:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:245,s1:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[225]} run data modify entity @s data.gomoku.win append value 225
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:205,s1:185,s2:165,s3:145,s4:125,s5:105,s6:85,s7:65,s8:45,s9:25,s10:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:245,s1:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:243,s1:261,s2:279,s3:297,s4:315,s5:333,s6:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:207,s1:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[225]} run data modify entity @s data.gomoku.win append value 225
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:243,s1:261,s2:279,s3:297,s4:315,s5:333,s6:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:207,s1:189}
