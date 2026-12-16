execute unless score #b227 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:226,s1:225,s2:224,s3:223,s4:222,s5:221,s6:220,s7:219,s8:218,s9:217,s10:216,s11:215,s12:214,s13:213,s14:212,s15:211,s16:210,s17:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[227]} run data modify entity @s data.gomoku.win append value 227
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:226,s1:225,s2:224,s3:223,s4:222,s5:221,s6:220,s7:219,s8:218,s9:217,s10:216,s11:215,s12:214,s13:213,s14:212,s15:211,s16:210,s17:209}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:208,s1:189,s2:170,s3:151,s4:132,s5:113,s6:94,s7:75,s8:56,s9:37,s10:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:246,s1:265,s2:284,s3:303,s4:322,s5:341,s6:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[227]} run data modify entity @s data.gomoku.win append value 227
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:208,s1:189,s2:170,s3:151,s4:132,s5:113,s6:94,s7:75,s8:56,s9:37,s10:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:246,s1:265,s2:284,s3:303,s4:322,s5:341,s6:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:207,s1:187,s2:167,s3:147,s4:127,s5:107,s6:87,s7:67,s8:47,s9:27,s10:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[227]} run data modify entity @s data.gomoku.win append value 227
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:207,s1:187,s2:167,s3:147,s4:127,s5:107,s6:87,s7:67,s8:47,s9:27,s10:7}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:245,s1:263,s2:281,s3:299,s4:317,s5:335,s6:353}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[227]} run data modify entity @s data.gomoku.win append value 227
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:245,s1:263,s2:281,s3:299,s4:317,s5:335,s6:353}
