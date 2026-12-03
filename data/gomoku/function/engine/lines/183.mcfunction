execute unless score #b183 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:182,s1:181,s2:180,s3:179,s4:178,s5:177,s6:176,s7:175,s8:174,s9:173,s10:172,s11:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:184,s1:185,s2:186,s3:187,s4:188,s5:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[183]} run data modify entity @s data.gomoku.win append value 183
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:182,s1:181,s2:180,s3:179,s4:178,s5:177,s6:176,s7:175,s8:174,s9:173,s10:172,s11:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:184,s1:185,s2:186,s3:187,s4:188,s5:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:164,s1:145,s2:126,s3:107,s4:88,s5:69,s6:50,s7:31,s8:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:202,s1:221,s2:240,s3:259,s4:278,s5:297,s6:316,s7:335,s8:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[183]} run data modify entity @s data.gomoku.win append value 183
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:164,s1:145,s2:126,s3:107,s4:88,s5:69,s6:50,s7:31,s8:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:202,s1:221,s2:240,s3:259,s4:278,s5:297,s6:316,s7:335,s8:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:163,s1:143,s2:123,s3:103,s4:83,s5:63,s6:43,s7:23,s8:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:203,s1:223,s2:243,s3:263,s4:283,s5:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[183]} run data modify entity @s data.gomoku.win append value 183
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:163,s1:143,s2:123,s3:103,s4:83,s5:63,s6:43,s7:23,s8:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:203,s1:223,s2:243,s3:263,s4:283,s5:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:201,s1:219,s2:237,s3:255,s4:273,s5:291,s6:309,s7:327,s8:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:165,s1:147,s2:129,s3:111,s4:93,s5:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[183]} run data modify entity @s data.gomoku.win append value 183
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:201,s1:219,s2:237,s3:255,s4:273,s5:291,s6:309,s7:327,s8:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:165,s1:147,s2:129,s3:111,s4:93,s5:75}
