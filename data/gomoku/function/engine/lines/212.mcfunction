execute unless score #b212 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:211,s1:210,s2:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:213,s1:214,s2:215,s3:216,s4:217,s5:218,s6:219,s7:220,s8:221,s9:222,s10:223,s11:224,s12:225,s13:226,s14:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[212]} run data modify entity @s data.gomoku.win append value 212
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:211,s1:210,s2:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:213,s1:214,s2:215,s3:216,s4:217,s5:218,s6:219,s7:220,s8:221,s9:222,s10:223,s11:224,s12:225,s13:226,s14:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:193,s1:174,s2:155,s3:136,s4:117,s5:98,s6:79,s7:60,s8:41,s9:22,s10:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:231,s1:250,s2:269,s3:288,s4:307,s5:326,s6:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[212]} run data modify entity @s data.gomoku.win append value 212
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:193,s1:174,s2:155,s3:136,s4:117,s5:98,s6:79,s7:60,s8:41,s9:22,s10:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:231,s1:250,s2:269,s3:288,s4:307,s5:326,s6:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:192,s1:172,s2:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:232,s1:252,s2:272,s3:292,s4:312,s5:332,s6:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[212]} run data modify entity @s data.gomoku.win append value 212
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:192,s1:172,s2:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:232,s1:252,s2:272,s3:292,s4:312,s5:332,s6:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:230,s1:248,s2:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:194,s1:176,s2:158,s3:140,s4:122,s5:104,s6:86,s7:68,s8:50,s9:32,s10:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[212]} run data modify entity @s data.gomoku.win append value 212
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:230,s1:248,s2:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:194,s1:176,s2:158,s3:140,s4:122,s5:104,s6:86,s7:68,s8:50,s9:32,s10:14}
