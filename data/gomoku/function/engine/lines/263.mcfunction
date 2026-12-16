execute unless score #b263 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:262,s1:261,s2:260,s3:259,s4:258,s5:257,s6:256,s7:255,s8:254,s9:253,s10:252,s11:251,s12:250,s13:249,s14:248,s15:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:264,s1:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[263]} run data modify entity @s data.gomoku.win append value 263
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:262,s1:261,s2:260,s3:259,s4:258,s5:257,s6:256,s7:255,s8:254,s9:253,s10:252,s11:251,s12:250,s13:249,s14:248,s15:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:264,s1:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:244,s1:225,s2:206,s3:187,s4:168,s5:149,s6:130,s7:111,s8:92,s9:73,s10:54,s11:35,s12:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:282,s1:301,s2:320,s3:339,s4:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[263]} run data modify entity @s data.gomoku.win append value 263
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:244,s1:225,s2:206,s3:187,s4:168,s5:149,s6:130,s7:111,s8:92,s9:73,s10:54,s11:35,s12:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:282,s1:301,s2:320,s3:339,s4:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:243,s1:223,s2:203,s3:183,s4:163,s5:143,s6:123,s7:103,s8:83,s9:63,s10:43,s11:23,s12:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:283,s1:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[263]} run data modify entity @s data.gomoku.win append value 263
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:243,s1:223,s2:203,s3:183,s4:163,s5:143,s6:123,s7:103,s8:83,s9:63,s10:43,s11:23,s12:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:283,s1:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:281,s1:299,s2:317,s3:335,s4:353}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:245,s1:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[263]} run data modify entity @s data.gomoku.win append value 263
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:281,s1:299,s2:317,s3:335,s4:353}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:245,s1:227}
