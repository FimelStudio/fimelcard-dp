execute unless score #b58 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:59,s1:60,s2:61,s3:62,s4:63,s5:64,s6:65,s7:66,s8:67,s9:68,s10:69,s11:70,s12:71,s13:72,s14:73,s15:74,s16:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[58]} run data modify entity @s data.gomoku.win append value 58
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:59,s1:60,s2:61,s3:62,s4:63,s5:64,s6:65,s7:66,s8:67,s9:68,s10:69,s11:70,s12:71,s13:72,s14:73,s15:74,s16:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:39,s1:20,s2:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:77,s1:96,s2:115,s3:134,s4:153,s5:172,s6:191,s7:210,s8:229,s9:248,s10:267,s11:286,s12:305,s13:324,s14:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[58]} run data modify entity @s data.gomoku.win append value 58
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:39,s1:20,s2:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:77,s1:96,s2:115,s3:134,s4:153,s5:172,s6:191,s7:210,s8:229,s9:248,s10:267,s11:286,s12:305,s13:324,s14:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:78,s1:98,s2:118,s3:138,s4:158,s5:178,s6:198,s7:218,s8:238,s9:258,s10:278,s11:298,s12:318,s13:338,s14:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[58]} run data modify entity @s data.gomoku.win append value 58
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:78,s1:98,s2:118,s3:138,s4:158,s5:178,s6:198,s7:218,s8:238,s9:258,s10:278,s11:298,s12:318,s13:338,s14:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:76}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:40,s1:22,s2:4}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[58]} run data modify entity @s data.gomoku.win append value 58
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:76}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:40,s1:22,s2:4}
