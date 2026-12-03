execute unless score #b166 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/14 {key:"left",s0:165,s1:164,s2:163,s3:162,s4:161,s5:160,s6:159,s7:158,s8:157,s9:156,s10:155,s11:154,s12:153,s13:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:167,s1:168,s2:169,s3:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[166]} run data modify entity @s data.gomoku.win append value 166
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/14 {key:"left",s0:165,s1:164,s2:163,s3:162,s4:161,s5:160,s6:159,s7:158,s8:157,s9:156,s10:155,s11:154,s12:153,s13:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:167,s1:168,s2:169,s3:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:147,s1:128,s2:109,s3:90,s4:71,s5:52,s6:33,s7:14}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:185,s1:204,s2:223,s3:242,s4:261,s5:280,s6:299,s7:318,s8:337,s9:356}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[166]} run data modify entity @s data.gomoku.win append value 166
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:147,s1:128,s2:109,s3:90,s4:71,s5:52,s6:33,s7:14}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:185,s1:204,s2:223,s3:242,s4:261,s5:280,s6:299,s7:318,s8:337,s9:356}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:146,s1:126,s2:106,s3:86,s4:66,s5:46,s6:26,s7:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:186,s1:206,s2:226,s3:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[166]} run data modify entity @s data.gomoku.win append value 166
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:146,s1:126,s2:106,s3:86,s4:66,s5:46,s6:26,s7:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:186,s1:206,s2:226,s3:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:184,s1:202,s2:220,s3:238,s4:256,s5:274,s6:292,s7:310,s8:328,s9:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/4 {key:"right",s0:148,s1:130,s2:112,s3:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[166]} run data modify entity @s data.gomoku.win append value 166
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:184,s1:202,s2:220,s3:238,s4:256,s5:274,s6:292,s7:310,s8:328,s9:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/4 {key:"right",s0:148,s1:130,s2:112,s3:94}
