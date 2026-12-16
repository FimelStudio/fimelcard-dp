execute unless score #b1 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:2,s1:3,s2:4,s3:5,s4:6,s5:7,s6:8,s7:9,s8:10,s9:11,s10:12,s11:13,s12:14,s13:15,s14:16,s15:17,s16:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[1]} run data modify entity @s data.gomoku.win append value 1
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:2,s1:3,s2:4,s3:5,s4:6,s5:7,s6:8,s7:9,s8:10,s9:11,s10:12,s11:13,s12:14,s13:15,s14:16,s15:17,s16:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:20,s1:39,s2:58,s3:77,s4:96,s5:115,s6:134,s7:153,s8:172,s9:191,s10:210,s11:229,s12:248,s13:267,s14:286,s15:305,s16:324,s17:343}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[1]} run data modify entity @s data.gomoku.win append value 1
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:20,s1:39,s2:58,s3:77,s4:96,s5:115,s6:134,s7:153,s8:172,s9:191,s10:210,s11:229,s12:248,s13:267,s14:286,s15:305,s16:324,s17:343}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/17 {key:"right",s0:21,s1:41,s2:61,s3:81,s4:101,s5:121,s6:141,s7:161,s8:181,s9:201,s10:221,s11:241,s12:261,s13:281,s14:301,s15:321,s16:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[1]} run data modify entity @s data.gomoku.win append value 1
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"right",s0:21,s1:41,s2:61,s3:81,s4:101,s5:121,s6:141,s7:161,s8:181,s9:201,s10:221,s11:241,s12:261,s13:281,s14:301,s15:321,s16:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/1 {key:"left",s0:19}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[1]} run data modify entity @s data.gomoku.win append value 1
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"left",s0:19}
