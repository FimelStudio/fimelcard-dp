execute unless score #b195 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:194,s1:193,s2:192,s3:191,s4:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:196,s1:197,s2:198,s3:199,s4:200,s5:201,s6:202,s7:203,s8:204,s9:205,s10:206,s11:207,s12:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[195]} run data modify entity @s data.gomoku.win append value 195
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:194,s1:193,s2:192,s3:191,s4:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:196,s1:197,s2:198,s3:199,s4:200,s5:201,s6:202,s7:203,s8:204,s9:205,s10:206,s11:207,s12:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:176,s1:157,s2:138,s3:119,s4:100,s5:81,s6:62,s7:43,s8:24,s9:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:214,s1:233,s2:252,s3:271,s4:290,s5:309,s6:328,s7:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[195]} run data modify entity @s data.gomoku.win append value 195
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:176,s1:157,s2:138,s3:119,s4:100,s5:81,s6:62,s7:43,s8:24,s9:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:214,s1:233,s2:252,s3:271,s4:290,s5:309,s6:328,s7:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:175,s1:155,s2:135,s3:115,s4:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:215,s1:235,s2:255,s3:275,s4:295,s5:315,s6:335,s7:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[195]} run data modify entity @s data.gomoku.win append value 195
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:175,s1:155,s2:135,s3:115,s4:95}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:215,s1:235,s2:255,s3:275,s4:295,s5:315,s6:335,s7:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:213,s1:231,s2:249,s3:267,s4:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:177,s1:159,s2:141,s3:123,s4:105,s5:87,s6:69,s7:51,s8:33,s9:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[195]} run data modify entity @s data.gomoku.win append value 195
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:213,s1:231,s2:249,s3:267,s4:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:177,s1:159,s2:141,s3:123,s4:105,s5:87,s6:69,s7:51,s8:33,s9:15}
