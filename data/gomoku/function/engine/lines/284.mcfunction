execute unless score #b284 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:283,s1:282,s2:281,s3:280,s4:279,s5:278,s6:277,s7:276,s8:275,s9:274,s10:273,s11:272,s12:271,s13:270,s14:269,s15:268,s16:267,s17:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[284]} run data modify entity @s data.gomoku.win append value 284
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:283,s1:282,s2:281,s3:280,s4:279,s5:278,s6:277,s7:276,s8:275,s9:274,s10:273,s11:272,s12:271,s13:270,s14:269,s15:268,s16:267,s17:266}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:265,s1:246,s2:227,s3:208,s4:189,s5:170,s6:151,s7:132,s8:113,s9:94,s10:75,s11:56,s12:37,s13:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:303,s1:322,s2:341,s3:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[284]} run data modify entity @s data.gomoku.win append value 284
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:265,s1:246,s2:227,s3:208,s4:189,s5:170,s6:151,s7:132,s8:113,s9:94,s10:75,s11:56,s12:37,s13:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:303,s1:322,s2:341,s3:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:264,s1:244,s2:224,s3:204,s4:184,s5:164,s6:144,s7:124,s8:104,s9:84,s10:64,s11:44,s12:24,s13:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[284]} run data modify entity @s data.gomoku.win append value 284
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:264,s1:244,s2:224,s3:204,s4:184,s5:164,s6:144,s7:124,s8:104,s9:84,s10:64,s11:44,s12:24,s13:4}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:302,s1:320,s2:338,s3:356}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[284]} run data modify entity @s data.gomoku.win append value 284
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:302,s1:320,s2:338,s3:356}
