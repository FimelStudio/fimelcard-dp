execute unless score #b286 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:287,s1:288,s2:289,s3:290,s4:291,s5:292,s6:293,s7:294,s8:295,s9:296,s10:297,s11:298,s12:299,s13:300,s14:301,s15:302,s16:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[286]} run data modify entity @s data.gomoku.win append value 286
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:287,s1:288,s2:289,s3:290,s4:291,s5:292,s6:293,s7:294,s8:295,s9:296,s10:297,s11:298,s12:299,s13:300,s14:301,s15:302,s16:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:267,s1:248,s2:229,s3:210,s4:191,s5:172,s6:153,s7:134,s8:115,s9:96,s10:77,s11:58,s12:39,s13:20,s14:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:305,s1:324,s2:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[286]} run data modify entity @s data.gomoku.win append value 286
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:267,s1:248,s2:229,s3:210,s4:191,s5:172,s6:153,s7:134,s8:115,s9:96,s10:77,s11:58,s12:39,s13:20,s14:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:305,s1:324,s2:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:306,s1:326,s2:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[286]} run data modify entity @s data.gomoku.win append value 286
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:306,s1:326,s2:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:268,s1:250,s2:232,s3:214,s4:196,s5:178,s6:160,s7:142,s8:124,s9:106,s10:88,s11:70,s12:52,s13:34,s14:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[286]} run data modify entity @s data.gomoku.win append value 286
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:268,s1:250,s2:232,s3:214,s4:196,s5:178,s6:160,s7:142,s8:124,s9:106,s10:88,s11:70,s12:52,s13:34,s14:16}
