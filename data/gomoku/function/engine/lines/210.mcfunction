execute unless score #b210 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:211,s1:212,s2:213,s3:214,s4:215,s5:216,s6:217,s7:218,s8:219,s9:220,s10:221,s11:222,s12:223,s13:224,s14:225,s15:226,s16:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[210]} run data modify entity @s data.gomoku.win append value 210
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:211,s1:212,s2:213,s3:214,s4:215,s5:216,s6:217,s7:218,s8:219,s9:220,s10:221,s11:222,s12:223,s13:224,s14:225,s15:226,s16:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:191,s1:172,s2:153,s3:134,s4:115,s5:96,s6:77,s7:58,s8:39,s9:20,s10:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:229,s1:248,s2:267,s3:286,s4:305,s5:324,s6:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[210]} run data modify entity @s data.gomoku.win append value 210
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:191,s1:172,s2:153,s3:134,s4:115,s5:96,s6:77,s7:58,s8:39,s9:20,s10:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:229,s1:248,s2:267,s3:286,s4:305,s5:324,s6:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:230,s1:250,s2:270,s3:290,s4:310,s5:330,s6:350}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[210]} run data modify entity @s data.gomoku.win append value 210
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:230,s1:250,s2:270,s3:290,s4:310,s5:330,s6:350}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:192,s1:174,s2:156,s3:138,s4:120,s5:102,s6:84,s7:66,s8:48,s9:30,s10:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[210]} run data modify entity @s data.gomoku.win append value 210
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:192,s1:174,s2:156,s3:138,s4:120,s5:102,s6:84,s7:66,s8:48,s9:30,s10:12}
