execute unless score #b248 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:249,s1:250,s2:251,s3:252,s4:253,s5:254,s6:255,s7:256,s8:257,s9:258,s10:259,s11:260,s12:261,s13:262,s14:263,s15:264,s16:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[248]} run data modify entity @s data.gomoku.win append value 248
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:249,s1:250,s2:251,s3:252,s4:253,s5:254,s6:255,s7:256,s8:257,s9:258,s10:259,s11:260,s12:261,s13:262,s14:263,s15:264,s16:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:229,s1:210,s2:191,s3:172,s4:153,s5:134,s6:115,s7:96,s8:77,s9:58,s10:39,s11:20,s12:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:267,s1:286,s2:305,s3:324,s4:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[248]} run data modify entity @s data.gomoku.win append value 248
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:229,s1:210,s2:191,s3:172,s4:153,s5:134,s6:115,s7:96,s8:77,s9:58,s10:39,s11:20,s12:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:267,s1:286,s2:305,s3:324,s4:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:268,s1:288,s2:308,s3:328,s4:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[248]} run data modify entity @s data.gomoku.win append value 248
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:268,s1:288,s2:308,s3:328,s4:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:230,s1:212,s2:194,s3:176,s4:158,s5:140,s6:122,s7:104,s8:86,s9:68,s10:50,s11:32,s12:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[248]} run data modify entity @s data.gomoku.win append value 248
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:230,s1:212,s2:194,s3:176,s4:158,s5:140,s6:122,s7:104,s8:86,s9:68,s10:50,s11:32,s12:14}
