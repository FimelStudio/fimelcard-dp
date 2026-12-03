execute unless score #b316 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:315,s1:314,s2:313,s3:312,s4:311,s5:310,s6:309,s7:308,s8:307,s9:306,s10:305,s11:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:317,s1:318,s2:319,s3:320,s4:321,s5:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[316]} run data modify entity @s data.gomoku.win append value 316
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:315,s1:314,s2:313,s3:312,s4:311,s5:310,s6:309,s7:308,s8:307,s9:306,s10:305,s11:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:317,s1:318,s2:319,s3:320,s4:321,s5:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:297,s1:278,s2:259,s3:240,s4:221,s5:202,s6:183,s7:164,s8:145,s9:126,s10:107,s11:88,s12:69,s13:50,s14:31,s15:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:335,s1:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[316]} run data modify entity @s data.gomoku.win append value 316
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:297,s1:278,s2:259,s3:240,s4:221,s5:202,s6:183,s7:164,s8:145,s9:126,s10:107,s11:88,s12:69,s13:50,s14:31,s15:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:335,s1:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:296,s1:276,s2:256,s3:236,s4:216,s5:196,s6:176,s7:156,s8:136,s9:116,s10:96,s11:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:336,s1:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[316]} run data modify entity @s data.gomoku.win append value 316
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:296,s1:276,s2:256,s3:236,s4:216,s5:196,s6:176,s7:156,s8:136,s9:116,s10:96,s11:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:336,s1:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:334,s1:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:298,s1:280,s2:262,s3:244,s4:226,s5:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[316]} run data modify entity @s data.gomoku.win append value 316
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:334,s1:352}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:298,s1:280,s2:262,s3:244,s4:226,s5:208}
