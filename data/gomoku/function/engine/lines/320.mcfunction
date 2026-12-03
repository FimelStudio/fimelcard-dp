execute unless score #b320 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:319,s1:318,s2:317,s3:316,s4:315,s5:314,s6:313,s7:312,s8:311,s9:310,s10:309,s11:308,s12:307,s13:306,s14:305,s15:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:321,s1:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[320]} run data modify entity @s data.gomoku.win append value 320
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:319,s1:318,s2:317,s3:316,s4:315,s5:314,s6:313,s7:312,s8:311,s9:310,s10:309,s11:308,s12:307,s13:306,s14:305,s15:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:321,s1:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:301,s1:282,s2:263,s3:244,s4:225,s5:206,s6:187,s7:168,s8:149,s9:130,s10:111,s11:92,s12:73,s13:54,s14:35,s15:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:339,s1:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[320]} run data modify entity @s data.gomoku.win append value 320
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:301,s1:282,s2:263,s3:244,s4:225,s5:206,s6:187,s7:168,s8:149,s9:130,s10:111,s11:92,s12:73,s13:54,s14:35,s15:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:339,s1:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:300,s1:280,s2:260,s3:240,s4:220,s5:200,s6:180,s7:160,s8:140,s9:120,s10:100,s11:80,s12:60,s13:40,s14:20,s15:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:340,s1:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[320]} run data modify entity @s data.gomoku.win append value 320
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:300,s1:280,s2:260,s3:240,s4:220,s5:200,s6:180,s7:160,s8:140,s9:120,s10:100,s11:80,s12:60,s13:40,s14:20,s15:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:340,s1:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:338,s1:356}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:302,s1:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[320]} run data modify entity @s data.gomoku.win append value 320
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:338,s1:356}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:302,s1:284}
