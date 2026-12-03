execute unless score #b54 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:53,s1:52,s2:51,s3:50,s4:49,s5:48,s6:47,s7:46,s8:45,s9:44,s10:43,s11:42,s12:41,s13:40,s14:39,s15:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:55,s1:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[54]} run data modify entity @s data.gomoku.win append value 54
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:53,s1:52,s2:51,s3:50,s4:49,s5:48,s6:47,s7:46,s8:45,s9:44,s10:43,s11:42,s12:41,s13:40,s14:39,s15:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:55,s1:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:35,s1:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:73,s1:92,s2:111,s3:130,s4:149,s5:168,s6:187,s7:206,s8:225,s9:244,s10:263,s11:282,s12:301,s13:320,s14:339,s15:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[54]} run data modify entity @s data.gomoku.win append value 54
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:35,s1:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:73,s1:92,s2:111,s3:130,s4:149,s5:168,s6:187,s7:206,s8:225,s9:244,s10:263,s11:282,s12:301,s13:320,s14:339,s15:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:34,s1:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:74,s1:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[54]} run data modify entity @s data.gomoku.win append value 54
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:34,s1:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:74,s1:94}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:72,s1:90,s2:108,s3:126,s4:144,s5:162,s6:180,s7:198,s8:216,s9:234,s10:252,s11:270,s12:288,s13:306,s14:324,s15:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:36,s1:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[54]} run data modify entity @s data.gomoku.win append value 54
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:72,s1:90,s2:108,s3:126,s4:144,s5:162,s6:180,s7:198,s8:216,s9:234,s10:252,s11:270,s12:288,s13:306,s14:324,s15:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:36,s1:18}
