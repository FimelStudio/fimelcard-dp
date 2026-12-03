execute unless score #b181 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:180,s1:179,s2:178,s3:177,s4:176,s5:175,s6:174,s7:173,s8:172,s9:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:182,s1:183,s2:184,s3:185,s4:186,s5:187,s6:188,s7:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[181]} run data modify entity @s data.gomoku.win append value 181
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:180,s1:179,s2:178,s3:177,s4:176,s5:175,s6:174,s7:173,s8:172,s9:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:182,s1:183,s2:184,s3:185,s4:186,s5:187,s6:188,s7:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:162,s1:143,s2:124,s3:105,s4:86,s5:67,s6:48,s7:29,s8:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:200,s1:219,s2:238,s3:257,s4:276,s5:295,s6:314,s7:333,s8:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[181]} run data modify entity @s data.gomoku.win append value 181
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:162,s1:143,s2:124,s3:105,s4:86,s5:67,s6:48,s7:29,s8:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:200,s1:219,s2:238,s3:257,s4:276,s5:295,s6:314,s7:333,s8:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:161,s1:141,s2:121,s3:101,s4:81,s5:61,s6:41,s7:21,s8:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:201,s1:221,s2:241,s3:261,s4:281,s5:301,s6:321,s7:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[181]} run data modify entity @s data.gomoku.win append value 181
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:161,s1:141,s2:121,s3:101,s4:81,s5:61,s6:41,s7:21,s8:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:201,s1:221,s2:241,s3:261,s4:281,s5:301,s6:321,s7:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:199,s1:217,s2:235,s3:253,s4:271,s5:289,s6:307,s7:325,s8:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:163,s1:145,s2:127,s3:109,s4:91,s5:73,s6:55,s7:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[181]} run data modify entity @s data.gomoku.win append value 181
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:199,s1:217,s2:235,s3:253,s4:271,s5:289,s6:307,s7:325,s8:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:163,s1:145,s2:127,s3:109,s4:91,s5:73,s6:55,s7:37}
