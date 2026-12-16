execute unless score #b339 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:338,s1:337,s2:336,s3:335,s4:334,s5:333,s6:332,s7:331,s8:330,s9:329,s10:328,s11:327,s12:326,s13:325,s14:324,s15:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:340,s1:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[339]} run data modify entity @s data.gomoku.win append value 339
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:338,s1:337,s2:336,s3:335,s4:334,s5:333,s6:332,s7:331,s8:330,s9:329,s10:328,s11:327,s12:326,s13:325,s14:324,s15:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:340,s1:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:320,s1:301,s2:282,s3:263,s4:244,s5:225,s6:206,s7:187,s8:168,s9:149,s10:130,s11:111,s12:92,s13:73,s14:54,s15:35,s16:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[339]} run data modify entity @s data.gomoku.win append value 339
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:320,s1:301,s2:282,s3:263,s4:244,s5:225,s6:206,s7:187,s8:168,s9:149,s10:130,s11:111,s12:92,s13:73,s14:54,s15:35,s16:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:319,s1:299,s2:279,s3:259,s4:239,s5:219,s6:199,s7:179,s8:159,s9:139,s10:119,s11:99,s12:79,s13:59,s14:39,s15:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[339]} run data modify entity @s data.gomoku.win append value 339
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:319,s1:299,s2:279,s3:259,s4:239,s5:219,s6:199,s7:179,s8:159,s9:139,s10:119,s11:99,s12:79,s13:59,s14:39,s15:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:357}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:321,s1:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[339]} run data modify entity @s data.gomoku.win append value 339
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:357}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:321,s1:303}
