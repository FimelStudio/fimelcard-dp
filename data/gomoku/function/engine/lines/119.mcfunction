execute unless score #b119 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:118,s1:117,s2:116,s3:115,s4:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:120,s1:121,s2:122,s3:123,s4:124,s5:125,s6:126,s7:127,s8:128,s9:129,s10:130,s11:131,s12:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[119]} run data modify entity @s data.gomoku.win append value 119
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:118,s1:117,s2:116,s3:115,s4:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:120,s1:121,s2:122,s3:123,s4:124,s5:125,s6:126,s7:127,s8:128,s9:129,s10:130,s11:131,s12:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:100,s1:81,s2:62,s3:43,s4:24,s5:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:138,s1:157,s2:176,s3:195,s4:214,s5:233,s6:252,s7:271,s8:290,s9:309,s10:328,s11:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[119]} run data modify entity @s data.gomoku.win append value 119
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:100,s1:81,s2:62,s3:43,s4:24,s5:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:138,s1:157,s2:176,s3:195,s4:214,s5:233,s6:252,s7:271,s8:290,s9:309,s10:328,s11:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:99,s1:79,s2:59,s3:39,s4:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:139,s1:159,s2:179,s3:199,s4:219,s5:239,s6:259,s7:279,s8:299,s9:319,s10:339,s11:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[119]} run data modify entity @s data.gomoku.win append value 119
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:99,s1:79,s2:59,s3:39,s4:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:139,s1:159,s2:179,s3:199,s4:219,s5:239,s6:259,s7:279,s8:299,s9:319,s10:339,s11:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:137,s1:155,s2:173,s3:191,s4:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:101,s1:83,s2:65,s3:47,s4:29,s5:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[119]} run data modify entity @s data.gomoku.win append value 119
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:137,s1:155,s2:173,s3:191,s4:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:101,s1:83,s2:65,s3:47,s4:29,s5:11}
