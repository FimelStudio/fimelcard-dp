execute unless score #b321 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:320,s1:319,s2:318,s3:317,s4:316,s5:315,s6:314,s7:313,s8:312,s9:311,s10:310,s11:309,s12:308,s13:307,s14:306,s15:305,s16:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[321]} run data modify entity @s data.gomoku.win append value 321
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:320,s1:319,s2:318,s3:317,s4:316,s5:315,s6:314,s7:313,s8:312,s9:311,s10:310,s11:309,s12:308,s13:307,s14:306,s15:305,s16:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:302,s1:283,s2:264,s3:245,s4:226,s5:207,s6:188,s7:169,s8:150,s9:131,s10:112,s11:93,s12:74,s13:55,s14:36,s15:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:340,s1:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[321]} run data modify entity @s data.gomoku.win append value 321
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:302,s1:283,s2:264,s3:245,s4:226,s5:207,s6:188,s7:169,s8:150,s9:131,s10:112,s11:93,s12:74,s13:55,s14:36,s15:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:340,s1:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:301,s1:281,s2:261,s3:241,s4:221,s5:201,s6:181,s7:161,s8:141,s9:121,s10:101,s11:81,s12:61,s13:41,s14:21,s15:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[321]} run data modify entity @s data.gomoku.win append value 321
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:301,s1:281,s2:261,s3:241,s4:221,s5:201,s6:181,s7:161,s8:141,s9:121,s10:101,s11:81,s12:61,s13:41,s14:21,s15:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:339,s1:357}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[321]} run data modify entity @s data.gomoku.win append value 321
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:339,s1:357}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:303}
