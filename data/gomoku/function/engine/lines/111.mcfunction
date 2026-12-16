execute unless score #b111 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:110,s1:109,s2:108,s3:107,s4:106,s5:105,s6:104,s7:103,s8:102,s9:101,s10:100,s11:99,s12:98,s13:97,s14:96,s15:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:112,s1:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[111]} run data modify entity @s data.gomoku.win append value 111
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:110,s1:109,s2:108,s3:107,s4:106,s5:105,s6:104,s7:103,s8:102,s9:101,s10:100,s11:99,s12:98,s13:97,s14:96,s15:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:112,s1:113}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:92,s1:73,s2:54,s3:35,s4:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:130,s1:149,s2:168,s3:187,s4:206,s5:225,s6:244,s7:263,s8:282,s9:301,s10:320,s11:339,s12:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[111]} run data modify entity @s data.gomoku.win append value 111
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:92,s1:73,s2:54,s3:35,s4:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:130,s1:149,s2:168,s3:187,s4:206,s5:225,s6:244,s7:263,s8:282,s9:301,s10:320,s11:339,s12:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:91,s1:71,s2:51,s3:31,s4:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:131,s1:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[111]} run data modify entity @s data.gomoku.win append value 111
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:91,s1:71,s2:51,s3:31,s4:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:131,s1:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:129,s1:147,s2:165,s3:183,s4:201,s5:219,s6:237,s7:255,s8:273,s9:291,s10:309,s11:327,s12:345}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:93,s1:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[111]} run data modify entity @s data.gomoku.win append value 111
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:129,s1:147,s2:165,s3:183,s4:201,s5:219,s6:237,s7:255,s8:273,s9:291,s10:309,s11:327,s12:345}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:93,s1:75}
