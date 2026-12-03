execute unless score #b303 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:302,s1:301,s2:300,s3:299,s4:298,s5:297,s6:296,s7:295,s8:294,s9:293,s10:292,s11:291,s12:290,s13:289,s14:288,s15:287,s16:286,s17:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[303]} run data modify entity @s data.gomoku.win append value 303
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:302,s1:301,s2:300,s3:299,s4:298,s5:297,s6:296,s7:295,s8:294,s9:293,s10:292,s11:291,s12:290,s13:289,s14:288,s15:287,s16:286,s17:285}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:284,s1:265,s2:246,s3:227,s4:208,s5:189,s6:170,s7:151,s8:132,s9:113,s10:94,s11:75,s12:56,s13:37,s14:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:322,s1:341,s2:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[303]} run data modify entity @s data.gomoku.win append value 303
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:284,s1:265,s2:246,s3:227,s4:208,s5:189,s6:170,s7:151,s8:132,s9:113,s10:94,s11:75,s12:56,s13:37,s14:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:322,s1:341,s2:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:283,s1:263,s2:243,s3:223,s4:203,s5:183,s6:163,s7:143,s8:123,s9:103,s10:83,s11:63,s12:43,s13:23,s14:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[303]} run data modify entity @s data.gomoku.win append value 303
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:283,s1:263,s2:243,s3:223,s4:203,s5:183,s6:163,s7:143,s8:123,s9:103,s10:83,s11:63,s12:43,s13:23,s14:3}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:321,s1:339,s2:357}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[303]} run data modify entity @s data.gomoku.win append value 303
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:321,s1:339,s2:357}
