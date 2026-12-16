execute unless score #b305 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:306,s1:307,s2:308,s3:309,s4:310,s5:311,s6:312,s7:313,s8:314,s9:315,s10:316,s11:317,s12:318,s13:319,s14:320,s15:321,s16:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[305]} run data modify entity @s data.gomoku.win append value 305
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:306,s1:307,s2:308,s3:309,s4:310,s5:311,s6:312,s7:313,s8:314,s9:315,s10:316,s11:317,s12:318,s13:319,s14:320,s15:321,s16:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:286,s1:267,s2:248,s3:229,s4:210,s5:191,s6:172,s7:153,s8:134,s9:115,s10:96,s11:77,s12:58,s13:39,s14:20,s15:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:324,s1:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[305]} run data modify entity @s data.gomoku.win append value 305
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:286,s1:267,s2:248,s3:229,s4:210,s5:191,s6:172,s7:153,s8:134,s9:115,s10:96,s11:77,s12:58,s13:39,s14:20,s15:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:324,s1:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:325,s1:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[305]} run data modify entity @s data.gomoku.win append value 305
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:325,s1:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:287,s1:269,s2:251,s3:233,s4:215,s5:197,s6:179,s7:161,s8:143,s9:125,s10:107,s11:89,s12:71,s13:53,s14:35,s15:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[305]} run data modify entity @s data.gomoku.win append value 305
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:287,s1:269,s2:251,s3:233,s4:215,s5:197,s6:179,s7:161,s8:143,s9:125,s10:107,s11:89,s12:71,s13:53,s14:35,s15:17}
