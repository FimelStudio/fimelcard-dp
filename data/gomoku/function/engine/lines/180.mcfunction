execute unless score #b180 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:179,s1:178,s2:177,s3:176,s4:175,s5:174,s6:173,s7:172,s8:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:181,s1:182,s2:183,s3:184,s4:185,s5:186,s6:187,s7:188,s8:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[180]} run data modify entity @s data.gomoku.win append value 180
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:179,s1:178,s2:177,s3:176,s4:175,s5:174,s6:173,s7:172,s8:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:181,s1:182,s2:183,s3:184,s4:185,s5:186,s6:187,s7:188,s8:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:161,s1:142,s2:123,s3:104,s4:85,s5:66,s6:47,s7:28,s8:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:199,s1:218,s2:237,s3:256,s4:275,s5:294,s6:313,s7:332,s8:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[180]} run data modify entity @s data.gomoku.win append value 180
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:161,s1:142,s2:123,s3:104,s4:85,s5:66,s6:47,s7:28,s8:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:199,s1:218,s2:237,s3:256,s4:275,s5:294,s6:313,s7:332,s8:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:160,s1:140,s2:120,s3:100,s4:80,s5:60,s6:40,s7:20,s8:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:200,s1:220,s2:240,s3:260,s4:280,s5:300,s6:320,s7:340,s8:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[180]} run data modify entity @s data.gomoku.win append value 180
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:160,s1:140,s2:120,s3:100,s4:80,s5:60,s6:40,s7:20,s8:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:200,s1:220,s2:240,s3:260,s4:280,s5:300,s6:320,s7:340,s8:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:198,s1:216,s2:234,s3:252,s4:270,s5:288,s6:306,s7:324,s8:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:162,s1:144,s2:126,s3:108,s4:90,s5:72,s6:54,s7:36,s8:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[180]} run data modify entity @s data.gomoku.win append value 180
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:198,s1:216,s2:234,s3:252,s4:270,s5:288,s6:306,s7:324,s8:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:162,s1:144,s2:126,s3:108,s4:90,s5:72,s6:54,s7:36,s8:18}
