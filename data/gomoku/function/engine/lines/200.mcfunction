execute unless score #b200 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:199,s1:198,s2:197,s3:196,s4:195,s5:194,s6:193,s7:192,s8:191,s9:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:201,s1:202,s2:203,s3:204,s4:205,s5:206,s6:207,s7:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[200]} run data modify entity @s data.gomoku.win append value 200
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:199,s1:198,s2:197,s3:196,s4:195,s5:194,s6:193,s7:192,s8:191,s9:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:201,s1:202,s2:203,s3:204,s4:205,s5:206,s6:207,s7:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:181,s1:162,s2:143,s3:124,s4:105,s5:86,s6:67,s7:48,s8:29,s9:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:219,s1:238,s2:257,s3:276,s4:295,s5:314,s6:333,s7:352}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[200]} run data modify entity @s data.gomoku.win append value 200
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:181,s1:162,s2:143,s3:124,s4:105,s5:86,s6:67,s7:48,s8:29,s9:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:219,s1:238,s2:257,s3:276,s4:295,s5:314,s6:333,s7:352}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:180,s1:160,s2:140,s3:120,s4:100,s5:80,s6:60,s7:40,s8:20,s9:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:220,s1:240,s2:260,s3:280,s4:300,s5:320,s6:340,s7:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[200]} run data modify entity @s data.gomoku.win append value 200
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:180,s1:160,s2:140,s3:120,s4:100,s5:80,s6:60,s7:40,s8:20,s9:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:220,s1:240,s2:260,s3:280,s4:300,s5:320,s6:340,s7:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:218,s1:236,s2:254,s3:272,s4:290,s5:308,s6:326,s7:344}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:182,s1:164,s2:146,s3:128,s4:110,s5:92,s6:74,s7:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[200]} run data modify entity @s data.gomoku.win append value 200
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:218,s1:236,s2:254,s3:272,s4:290,s5:308,s6:326,s7:344}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:182,s1:164,s2:146,s3:128,s4:110,s5:92,s6:74,s7:56}
