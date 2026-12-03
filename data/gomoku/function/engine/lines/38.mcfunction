execute unless score #b38 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:39,s1:40,s2:41,s3:42,s4:43,s5:44,s6:45,s7:46,s8:47,s9:48,s10:49,s11:50,s12:51,s13:52,s14:53,s15:54,s16:55,s17:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[38]} run data modify entity @s data.gomoku.win append value 38
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:39,s1:40,s2:41,s3:42,s4:43,s5:44,s6:45,s7:46,s8:47,s9:48,s10:49,s11:50,s12:51,s13:52,s14:53,s15:54,s16:55,s17:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:19,s1:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:57,s1:76,s2:95,s3:114,s4:133,s5:152,s6:171,s7:190,s8:209,s9:228,s10:247,s11:266,s12:285,s13:304,s14:323,s15:342}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[38]} run data modify entity @s data.gomoku.win append value 38
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:19,s1:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:57,s1:76,s2:95,s3:114,s4:133,s5:152,s6:171,s7:190,s8:209,s9:228,s10:247,s11:266,s12:285,s13:304,s14:323,s15:342}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:58,s1:78,s2:98,s3:118,s4:138,s5:158,s6:178,s7:198,s8:218,s9:238,s10:258,s11:278,s12:298,s13:318,s14:338,s15:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[38]} run data modify entity @s data.gomoku.win append value 38
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:58,s1:78,s2:98,s3:118,s4:138,s5:158,s6:178,s7:198,s8:218,s9:238,s10:258,s11:278,s12:298,s13:318,s14:338,s15:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:20,s1:2}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[38]} run data modify entity @s data.gomoku.win append value 38
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:20,s1:2}
