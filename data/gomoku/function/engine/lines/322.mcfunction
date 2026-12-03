execute unless score #b322 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:321,s1:320,s2:319,s3:318,s4:317,s5:316,s6:315,s7:314,s8:313,s9:312,s10:311,s11:310,s12:309,s13:308,s14:307,s15:306,s16:305,s17:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[322]} run data modify entity @s data.gomoku.win append value 322
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:321,s1:320,s2:319,s3:318,s4:317,s5:316,s6:315,s7:314,s8:313,s9:312,s10:311,s11:310,s12:309,s13:308,s14:307,s15:306,s16:305,s17:304}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:303,s1:284,s2:265,s3:246,s4:227,s5:208,s6:189,s7:170,s8:151,s9:132,s10:113,s11:94,s12:75,s13:56,s14:37,s15:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:341,s1:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[322]} run data modify entity @s data.gomoku.win append value 322
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:303,s1:284,s2:265,s3:246,s4:227,s5:208,s6:189,s7:170,s8:151,s9:132,s10:113,s11:94,s12:75,s13:56,s14:37,s15:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:341,s1:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:302,s1:282,s2:262,s3:242,s4:222,s5:202,s6:182,s7:162,s8:142,s9:122,s10:102,s11:82,s12:62,s13:42,s14:22,s15:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[322]} run data modify entity @s data.gomoku.win append value 322
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:302,s1:282,s2:262,s3:242,s4:222,s5:202,s6:182,s7:162,s8:142,s9:122,s10:102,s11:82,s12:62,s13:42,s14:22,s15:2}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:340,s1:358}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[322]} run data modify entity @s data.gomoku.win append value 322
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:340,s1:358}
