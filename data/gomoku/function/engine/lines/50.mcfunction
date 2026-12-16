execute unless score #b50 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:49,s1:48,s2:47,s3:46,s4:45,s5:44,s6:43,s7:42,s8:41,s9:40,s10:39,s11:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:51,s1:52,s2:53,s3:54,s4:55,s5:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[50]} run data modify entity @s data.gomoku.win append value 50
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:49,s1:48,s2:47,s3:46,s4:45,s5:44,s6:43,s7:42,s8:41,s9:40,s10:39,s11:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:51,s1:52,s2:53,s3:54,s4:55,s5:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:31,s1:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:69,s1:88,s2:107,s3:126,s4:145,s5:164,s6:183,s7:202,s8:221,s9:240,s10:259,s11:278,s12:297,s13:316,s14:335,s15:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[50]} run data modify entity @s data.gomoku.win append value 50
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:31,s1:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:69,s1:88,s2:107,s3:126,s4:145,s5:164,s6:183,s7:202,s8:221,s9:240,s10:259,s11:278,s12:297,s13:316,s14:335,s15:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:30,s1:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:70,s1:90,s2:110,s3:130,s4:150,s5:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[50]} run data modify entity @s data.gomoku.win append value 50
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:30,s1:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:70,s1:90,s2:110,s3:130,s4:150,s5:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:68,s1:86,s2:104,s3:122,s4:140,s5:158,s6:176,s7:194,s8:212,s9:230,s10:248,s11:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:32,s1:14}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[50]} run data modify entity @s data.gomoku.win append value 50
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:68,s1:86,s2:104,s3:122,s4:140,s5:158,s6:176,s7:194,s8:212,s9:230,s10:248,s11:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:32,s1:14}
