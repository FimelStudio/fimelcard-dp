execute unless score #b328 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:327,s1:326,s2:325,s3:324,s4:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:329,s1:330,s2:331,s3:332,s4:333,s5:334,s6:335,s7:336,s8:337,s9:338,s10:339,s11:340,s12:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[328]} run data modify entity @s data.gomoku.win append value 328
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:327,s1:326,s2:325,s3:324,s4:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:329,s1:330,s2:331,s3:332,s4:333,s5:334,s6:335,s7:336,s8:337,s9:338,s10:339,s11:340,s12:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:309,s1:290,s2:271,s3:252,s4:233,s5:214,s6:195,s7:176,s8:157,s9:138,s10:119,s11:100,s12:81,s13:62,s14:43,s15:24,s16:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[328]} run data modify entity @s data.gomoku.win append value 328
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:309,s1:290,s2:271,s3:252,s4:233,s5:214,s6:195,s7:176,s8:157,s9:138,s10:119,s11:100,s12:81,s13:62,s14:43,s15:24,s16:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:308,s1:288,s2:268,s3:248,s4:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[328]} run data modify entity @s data.gomoku.win append value 328
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:308,s1:288,s2:268,s3:248,s4:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:310,s1:292,s2:274,s3:256,s4:238,s5:220,s6:202,s7:184,s8:166,s9:148,s10:130,s11:112,s12:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[328]} run data modify entity @s data.gomoku.win append value 328
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:310,s1:292,s2:274,s3:256,s4:238,s5:220,s6:202,s7:184,s8:166,s9:148,s10:130,s11:112,s12:94}
