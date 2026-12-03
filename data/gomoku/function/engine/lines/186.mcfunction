execute unless score #b186 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:185,s1:184,s2:183,s3:182,s4:181,s5:180,s6:179,s7:178,s8:177,s9:176,s10:175,s11:174,s12:173,s13:172,s14:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:187,s1:188,s2:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[186]} run data modify entity @s data.gomoku.win append value 186
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:185,s1:184,s2:183,s3:182,s4:181,s5:180,s6:179,s7:178,s8:177,s9:176,s10:175,s11:174,s12:173,s13:172,s14:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:187,s1:188,s2:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:167,s1:148,s2:129,s3:110,s4:91,s5:72,s6:53,s7:34,s8:15}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:205,s1:224,s2:243,s3:262,s4:281,s5:300,s6:319,s7:338,s8:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[186]} run data modify entity @s data.gomoku.win append value 186
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:167,s1:148,s2:129,s3:110,s4:91,s5:72,s6:53,s7:34,s8:15}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:205,s1:224,s2:243,s3:262,s4:281,s5:300,s6:319,s7:338,s8:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:166,s1:146,s2:126,s3:106,s4:86,s5:66,s6:46,s7:26,s8:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:206,s1:226,s2:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[186]} run data modify entity @s data.gomoku.win append value 186
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:166,s1:146,s2:126,s3:106,s4:86,s5:66,s6:46,s7:26,s8:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:206,s1:226,s2:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:204,s1:222,s2:240,s3:258,s4:276,s5:294,s6:312,s7:330,s8:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:168,s1:150,s2:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[186]} run data modify entity @s data.gomoku.win append value 186
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:204,s1:222,s2:240,s3:258,s4:276,s5:294,s6:312,s7:330,s8:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:168,s1:150,s2:132}
