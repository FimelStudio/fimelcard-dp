execute unless score #b275 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:274,s1:273,s2:272,s3:271,s4:270,s5:269,s6:268,s7:267,s8:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:276,s1:277,s2:278,s3:279,s4:280,s5:281,s6:282,s7:283,s8:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[275]} run data modify entity @s data.gomoku.win append value 275
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:274,s1:273,s2:272,s3:271,s4:270,s5:269,s6:268,s7:267,s8:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:276,s1:277,s2:278,s3:279,s4:280,s5:281,s6:282,s7:283,s8:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:256,s1:237,s2:218,s3:199,s4:180,s5:161,s6:142,s7:123,s8:104,s9:85,s10:66,s11:47,s12:28,s13:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:294,s1:313,s2:332,s3:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[275]} run data modify entity @s data.gomoku.win append value 275
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:256,s1:237,s2:218,s3:199,s4:180,s5:161,s6:142,s7:123,s8:104,s9:85,s10:66,s11:47,s12:28,s13:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:294,s1:313,s2:332,s3:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:255,s1:235,s2:215,s3:195,s4:175,s5:155,s6:135,s7:115,s8:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:295,s1:315,s2:335,s3:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[275]} run data modify entity @s data.gomoku.win append value 275
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:255,s1:235,s2:215,s3:195,s4:175,s5:155,s6:135,s7:115,s8:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:295,s1:315,s2:335,s3:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:293,s1:311,s2:329,s3:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:257,s1:239,s2:221,s3:203,s4:185,s5:167,s6:149,s7:131,s8:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[275]} run data modify entity @s data.gomoku.win append value 275
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:293,s1:311,s2:329,s3:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:257,s1:239,s2:221,s3:203,s4:185,s5:167,s6:149,s7:131,s8:113}
