execute unless score #b301 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:300,s1:299,s2:298,s3:297,s4:296,s5:295,s6:294,s7:293,s8:292,s9:291,s10:290,s11:289,s12:288,s13:287,s14:286,s15:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:302,s1:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[301]} run data modify entity @s data.gomoku.win append value 301
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:300,s1:299,s2:298,s3:297,s4:296,s5:295,s6:294,s7:293,s8:292,s9:291,s10:290,s11:289,s12:288,s13:287,s14:286,s15:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:302,s1:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:282,s1:263,s2:244,s3:225,s4:206,s5:187,s6:168,s7:149,s8:130,s9:111,s10:92,s11:73,s12:54,s13:35,s14:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:320,s1:339,s2:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[301]} run data modify entity @s data.gomoku.win append value 301
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:282,s1:263,s2:244,s3:225,s4:206,s5:187,s6:168,s7:149,s8:130,s9:111,s10:92,s11:73,s12:54,s13:35,s14:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:320,s1:339,s2:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:281,s1:261,s2:241,s3:221,s4:201,s5:181,s6:161,s7:141,s8:121,s9:101,s10:81,s11:61,s12:41,s13:21,s14:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:321,s1:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[301]} run data modify entity @s data.gomoku.win append value 301
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:281,s1:261,s2:241,s3:221,s4:201,s5:181,s6:161,s7:141,s8:121,s9:101,s10:81,s11:61,s12:41,s13:21,s14:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:321,s1:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:319,s1:337,s2:355}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:283,s1:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[301]} run data modify entity @s data.gomoku.win append value 301
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:319,s1:337,s2:355}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:283,s1:265}
