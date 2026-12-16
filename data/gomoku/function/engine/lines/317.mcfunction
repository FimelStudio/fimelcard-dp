execute unless score #b317 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:316,s1:315,s2:314,s3:313,s4:312,s5:311,s6:310,s7:309,s8:308,s9:307,s10:306,s11:305,s12:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:318,s1:319,s2:320,s3:321,s4:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[317]} run data modify entity @s data.gomoku.win append value 317
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:316,s1:315,s2:314,s3:313,s4:312,s5:311,s6:310,s7:309,s8:308,s9:307,s10:306,s11:305,s12:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:318,s1:319,s2:320,s3:321,s4:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:298,s1:279,s2:260,s3:241,s4:222,s5:203,s6:184,s7:165,s8:146,s9:127,s10:108,s11:89,s12:70,s13:51,s14:32,s15:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:336,s1:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[317]} run data modify entity @s data.gomoku.win append value 317
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:298,s1:279,s2:260,s3:241,s4:222,s5:203,s6:184,s7:165,s8:146,s9:127,s10:108,s11:89,s12:70,s13:51,s14:32,s15:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:336,s1:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:297,s1:277,s2:257,s3:237,s4:217,s5:197,s6:177,s7:157,s8:137,s9:117,s10:97,s11:77,s12:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:337,s1:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[317]} run data modify entity @s data.gomoku.win append value 317
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:297,s1:277,s2:257,s3:237,s4:217,s5:197,s6:177,s7:157,s8:137,s9:117,s10:97,s11:77,s12:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:337,s1:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:335,s1:353}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:299,s1:281,s2:263,s3:245,s4:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[317]} run data modify entity @s data.gomoku.win append value 317
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:335,s1:353}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:299,s1:281,s2:263,s3:245,s4:227}
