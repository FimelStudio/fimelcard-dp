execute unless score #b289 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:288,s1:287,s2:286,s3:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:290,s1:291,s2:292,s3:293,s4:294,s5:295,s6:296,s7:297,s8:298,s9:299,s10:300,s11:301,s12:302,s13:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[289]} run data modify entity @s data.gomoku.win append value 289
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:288,s1:287,s2:286,s3:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:290,s1:291,s2:292,s3:293,s4:294,s5:295,s6:296,s7:297,s8:298,s9:299,s10:300,s11:301,s12:302,s13:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:270,s1:251,s2:232,s3:213,s4:194,s5:175,s6:156,s7:137,s8:118,s9:99,s10:80,s11:61,s12:42,s13:23,s14:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:308,s1:327,s2:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[289]} run data modify entity @s data.gomoku.win append value 289
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:270,s1:251,s2:232,s3:213,s4:194,s5:175,s6:156,s7:137,s8:118,s9:99,s10:80,s11:61,s12:42,s13:23,s14:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:308,s1:327,s2:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:269,s1:249,s2:229,s3:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:309,s1:329,s2:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[289]} run data modify entity @s data.gomoku.win append value 289
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:269,s1:249,s2:229,s3:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:309,s1:329,s2:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:307,s1:325,s2:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/14 {key:"right",s0:271,s1:253,s2:235,s3:217,s4:199,s5:181,s6:163,s7:145,s8:127,s9:109,s10:91,s11:73,s12:55,s13:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[289]} run data modify entity @s data.gomoku.win append value 289
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:307,s1:325,s2:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"right",s0:271,s1:253,s2:235,s3:217,s4:199,s5:181,s6:163,s7:145,s8:127,s9:109,s10:91,s11:73,s12:55,s13:37}
