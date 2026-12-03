execute unless score #b2 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:1,s1:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:3,s1:4,s2:5,s3:6,s4:7,s5:8,s6:9,s7:10,s8:11,s9:12,s10:13,s11:14,s12:15,s13:16,s14:17,s15:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[2]} run data modify entity @s data.gomoku.win append value 2
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:1,s1:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:3,s1:4,s2:5,s3:6,s4:7,s5:8,s6:9,s7:10,s8:11,s9:12,s10:13,s11:14,s12:15,s13:16,s14:17,s15:18}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:21,s1:40,s2:59,s3:78,s4:97,s5:116,s6:135,s7:154,s8:173,s9:192,s10:211,s11:230,s12:249,s13:268,s14:287,s15:306,s16:325,s17:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[2]} run data modify entity @s data.gomoku.win append value 2
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:21,s1:40,s2:59,s3:78,s4:97,s5:116,s6:135,s7:154,s8:173,s9:192,s10:211,s11:230,s12:249,s13:268,s14:287,s15:306,s16:325,s17:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:22,s1:42,s2:62,s3:82,s4:102,s5:122,s6:142,s7:162,s8:182,s9:202,s10:222,s11:242,s12:262,s13:282,s14:302,s15:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[2]} run data modify entity @s data.gomoku.win append value 2
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:22,s1:42,s2:62,s3:82,s4:102,s5:122,s6:142,s7:162,s8:182,s9:202,s10:222,s11:242,s12:262,s13:282,s14:302,s15:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:20,s1:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[2]} run data modify entity @s data.gomoku.win append value 2
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:20,s1:38}
