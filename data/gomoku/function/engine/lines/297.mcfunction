execute unless score #b297 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:296,s1:295,s2:294,s3:293,s4:292,s5:291,s6:290,s7:289,s8:288,s9:287,s10:286,s11:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:298,s1:299,s2:300,s3:301,s4:302,s5:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[297]} run data modify entity @s data.gomoku.win append value 297
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:296,s1:295,s2:294,s3:293,s4:292,s5:291,s6:290,s7:289,s8:288,s9:287,s10:286,s11:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:298,s1:299,s2:300,s3:301,s4:302,s5:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:278,s1:259,s2:240,s3:221,s4:202,s5:183,s6:164,s7:145,s8:126,s9:107,s10:88,s11:69,s12:50,s13:31,s14:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:316,s1:335,s2:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[297]} run data modify entity @s data.gomoku.win append value 297
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:278,s1:259,s2:240,s3:221,s4:202,s5:183,s6:164,s7:145,s8:126,s9:107,s10:88,s11:69,s12:50,s13:31,s14:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:316,s1:335,s2:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:277,s1:257,s2:237,s3:217,s4:197,s5:177,s6:157,s7:137,s8:117,s9:97,s10:77,s11:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:317,s1:337,s2:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[297]} run data modify entity @s data.gomoku.win append value 297
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:277,s1:257,s2:237,s3:217,s4:197,s5:177,s6:157,s7:137,s8:117,s9:97,s10:77,s11:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:317,s1:337,s2:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:315,s1:333,s2:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:279,s1:261,s2:243,s3:225,s4:207,s5:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[297]} run data modify entity @s data.gomoku.win append value 297
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:315,s1:333,s2:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:279,s1:261,s2:243,s3:225,s4:207,s5:189}
