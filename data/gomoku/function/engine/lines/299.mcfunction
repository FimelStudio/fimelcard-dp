execute unless score #b299 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:298,s1:297,s2:296,s3:295,s4:294,s5:293,s6:292,s7:291,s8:290,s9:289,s10:288,s11:287,s12:286,s13:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:300,s1:301,s2:302,s3:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[299]} run data modify entity @s data.gomoku.win append value 299
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:298,s1:297,s2:296,s3:295,s4:294,s5:293,s6:292,s7:291,s8:290,s9:289,s10:288,s11:287,s12:286,s13:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:300,s1:301,s2:302,s3:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:280,s1:261,s2:242,s3:223,s4:204,s5:185,s6:166,s7:147,s8:128,s9:109,s10:90,s11:71,s12:52,s13:33,s14:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:318,s1:337,s2:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[299]} run data modify entity @s data.gomoku.win append value 299
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:280,s1:261,s2:242,s3:223,s4:204,s5:185,s6:166,s7:147,s8:128,s9:109,s10:90,s11:71,s12:52,s13:33,s14:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:318,s1:337,s2:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:279,s1:259,s2:239,s3:219,s4:199,s5:179,s6:159,s7:139,s8:119,s9:99,s10:79,s11:59,s12:39,s13:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:319,s1:339,s2:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[299]} run data modify entity @s data.gomoku.win append value 299
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:279,s1:259,s2:239,s3:219,s4:199,s5:179,s6:159,s7:139,s8:119,s9:99,s10:79,s11:59,s12:39,s13:19}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:319,s1:339,s2:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:317,s1:335,s2:353}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:281,s1:263,s2:245,s3:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[299]} run data modify entity @s data.gomoku.win append value 299
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:317,s1:335,s2:353}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:281,s1:263,s2:245,s3:227}
