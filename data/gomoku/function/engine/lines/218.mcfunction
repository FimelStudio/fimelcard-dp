execute unless score #b218 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:217,s1:216,s2:215,s3:214,s4:213,s5:212,s6:211,s7:210,s8:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:219,s1:220,s2:221,s3:222,s4:223,s5:224,s6:225,s7:226,s8:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[218]} run data modify entity @s data.gomoku.win append value 218
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:217,s1:216,s2:215,s3:214,s4:213,s5:212,s6:211,s7:210,s8:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:219,s1:220,s2:221,s3:222,s4:223,s5:224,s6:225,s7:226,s8:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:199,s1:180,s2:161,s3:142,s4:123,s5:104,s6:85,s7:66,s8:47,s9:28,s10:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:237,s1:256,s2:275,s3:294,s4:313,s5:332,s6:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[218]} run data modify entity @s data.gomoku.win append value 218
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:199,s1:180,s2:161,s3:142,s4:123,s5:104,s6:85,s7:66,s8:47,s9:28,s10:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:237,s1:256,s2:275,s3:294,s4:313,s5:332,s6:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:198,s1:178,s2:158,s3:138,s4:118,s5:98,s6:78,s7:58,s8:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:238,s1:258,s2:278,s3:298,s4:318,s5:338,s6:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[218]} run data modify entity @s data.gomoku.win append value 218
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:198,s1:178,s2:158,s3:138,s4:118,s5:98,s6:78,s7:58,s8:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:238,s1:258,s2:278,s3:298,s4:318,s5:338,s6:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:236,s1:254,s2:272,s3:290,s4:308,s5:326,s6:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:200,s1:182,s2:164,s3:146,s4:128,s5:110,s6:92,s7:74,s8:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[218]} run data modify entity @s data.gomoku.win append value 218
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:236,s1:254,s2:272,s3:290,s4:308,s5:326,s6:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:200,s1:182,s2:164,s3:146,s4:128,s5:110,s6:92,s7:74,s8:56}
