execute unless score #b319 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:318,s1:317,s2:316,s3:315,s4:314,s5:313,s6:312,s7:311,s8:310,s9:309,s10:308,s11:307,s12:306,s13:305,s14:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:320,s1:321,s2:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[319]} run data modify entity @s data.gomoku.win append value 319
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:318,s1:317,s2:316,s3:315,s4:314,s5:313,s6:312,s7:311,s8:310,s9:309,s10:308,s11:307,s12:306,s13:305,s14:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:320,s1:321,s2:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:300,s1:281,s2:262,s3:243,s4:224,s5:205,s6:186,s7:167,s8:148,s9:129,s10:110,s11:91,s12:72,s13:53,s14:34,s15:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:338,s1:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[319]} run data modify entity @s data.gomoku.win append value 319
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:300,s1:281,s2:262,s3:243,s4:224,s5:205,s6:186,s7:167,s8:148,s9:129,s10:110,s11:91,s12:72,s13:53,s14:34,s15:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:338,s1:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:299,s1:279,s2:259,s3:239,s4:219,s5:199,s6:179,s7:159,s8:139,s9:119,s10:99,s11:79,s12:59,s13:39,s14:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:339,s1:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[319]} run data modify entity @s data.gomoku.win append value 319
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:299,s1:279,s2:259,s3:239,s4:219,s5:199,s6:179,s7:159,s8:139,s9:119,s10:99,s11:79,s12:59,s13:39,s14:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:339,s1:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:337,s1:355}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:301,s1:283,s2:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[319]} run data modify entity @s data.gomoku.win append value 319
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:337,s1:355}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:301,s1:283,s2:265}
