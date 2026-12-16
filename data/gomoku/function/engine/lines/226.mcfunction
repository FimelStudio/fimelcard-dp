execute unless score #b226 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:225,s1:224,s2:223,s3:222,s4:221,s5:220,s6:219,s7:218,s8:217,s9:216,s10:215,s11:214,s12:213,s13:212,s14:211,s15:210,s16:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[226]} run data modify entity @s data.gomoku.win append value 226
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:225,s1:224,s2:223,s3:222,s4:221,s5:220,s6:219,s7:218,s8:217,s9:216,s10:215,s11:214,s12:213,s13:212,s14:211,s15:210,s16:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:207,s1:188,s2:169,s3:150,s4:131,s5:112,s6:93,s7:74,s8:55,s9:36,s10:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:245,s1:264,s2:283,s3:302,s4:321,s5:340,s6:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[226]} run data modify entity @s data.gomoku.win append value 226
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:207,s1:188,s2:169,s3:150,s4:131,s5:112,s6:93,s7:74,s8:55,s9:36,s10:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:245,s1:264,s2:283,s3:302,s4:321,s5:340,s6:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:206,s1:186,s2:166,s3:146,s4:126,s5:106,s6:86,s7:66,s8:46,s9:26,s10:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[226]} run data modify entity @s data.gomoku.win append value 226
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:206,s1:186,s2:166,s3:146,s4:126,s5:106,s6:86,s7:66,s8:46,s9:26,s10:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:244,s1:262,s2:280,s3:298,s4:316,s5:334,s6:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[226]} run data modify entity @s data.gomoku.win append value 226
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:244,s1:262,s2:280,s3:298,s4:316,s5:334,s6:352}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:208}
