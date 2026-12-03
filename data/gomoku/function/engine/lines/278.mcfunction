execute unless score #b278 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:277,s1:276,s2:275,s3:274,s4:273,s5:272,s6:271,s7:270,s8:269,s9:268,s10:267,s11:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:279,s1:280,s2:281,s3:282,s4:283,s5:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[278]} run data modify entity @s data.gomoku.win append value 278
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:277,s1:276,s2:275,s3:274,s4:273,s5:272,s6:271,s7:270,s8:269,s9:268,s10:267,s11:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:279,s1:280,s2:281,s3:282,s4:283,s5:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:259,s1:240,s2:221,s3:202,s4:183,s5:164,s6:145,s7:126,s8:107,s9:88,s10:69,s11:50,s12:31,s13:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:297,s1:316,s2:335,s3:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[278]} run data modify entity @s data.gomoku.win append value 278
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:259,s1:240,s2:221,s3:202,s4:183,s5:164,s6:145,s7:126,s8:107,s9:88,s10:69,s11:50,s12:31,s13:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:297,s1:316,s2:335,s3:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:258,s1:238,s2:218,s3:198,s4:178,s5:158,s6:138,s7:118,s8:98,s9:78,s10:58,s11:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:298,s1:318,s2:338,s3:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[278]} run data modify entity @s data.gomoku.win append value 278
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:258,s1:238,s2:218,s3:198,s4:178,s5:158,s6:138,s7:118,s8:98,s9:78,s10:58,s11:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:298,s1:318,s2:338,s3:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/4 {key:"left",s0:296,s1:314,s2:332,s3:350}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:260,s1:242,s2:224,s3:206,s4:188,s5:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[278]} run data modify entity @s data.gomoku.win append value 278
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"left",s0:296,s1:314,s2:332,s3:350}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:260,s1:242,s2:224,s3:206,s4:188,s5:170}
