execute unless score #b51 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:50,s1:49,s2:48,s3:47,s4:46,s5:45,s6:44,s7:43,s8:42,s9:41,s10:40,s11:39,s12:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:52,s1:53,s2:54,s3:55,s4:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[51]} run data modify entity @s data.gomoku.win append value 51
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:50,s1:49,s2:48,s3:47,s4:46,s5:45,s6:44,s7:43,s8:42,s9:41,s10:40,s11:39,s12:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:52,s1:53,s2:54,s3:55,s4:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:32,s1:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:70,s1:89,s2:108,s3:127,s4:146,s5:165,s6:184,s7:203,s8:222,s9:241,s10:260,s11:279,s12:298,s13:317,s14:336,s15:355}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[51]} run data modify entity @s data.gomoku.win append value 51
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:32,s1:13}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:70,s1:89,s2:108,s3:127,s4:146,s5:165,s6:184,s7:203,s8:222,s9:241,s10:260,s11:279,s12:298,s13:317,s14:336,s15:355}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:31,s1:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/5 {key:"right",s0:71,s1:91,s2:111,s3:131,s4:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[51]} run data modify entity @s data.gomoku.win append value 51
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:31,s1:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"right",s0:71,s1:91,s2:111,s3:131,s4:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:69,s1:87,s2:105,s3:123,s4:141,s5:159,s6:177,s7:195,s8:213,s9:231,s10:249,s11:267,s12:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:33,s1:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[51]} run data modify entity @s data.gomoku.win append value 51
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:69,s1:87,s2:105,s3:123,s4:141,s5:159,s6:177,s7:195,s8:213,s9:231,s10:249,s11:267,s12:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:33,s1:15}
