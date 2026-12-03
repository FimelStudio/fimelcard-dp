execute unless score #b18 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:17,s1:16,s2:15,s3:14,s4:13,s5:12,s6:11,s7:10,s8:9,s9:8,s10:7,s11:6,s12:5,s13:4,s14:3,s15:2,s16:1,s17:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[18]} run data modify entity @s data.gomoku.win append value 18
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:17,s1:16,s2:15,s3:14,s4:13,s5:12,s6:11,s7:10,s8:9,s9:8,s10:7,s11:6,s12:5,s13:4,s14:3,s15:2,s16:1,s17:0}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/18 {key:"right",s0:37,s1:56,s2:75,s3:94,s4:113,s5:132,s6:151,s7:170,s8:189,s9:208,s10:227,s11:246,s12:265,s13:284,s14:303,s15:322,s16:341,s17:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[18]} run data modify entity @s data.gomoku.win append value 18
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"right",s0:37,s1:56,s2:75,s3:94,s4:113,s5:132,s6:151,s7:170,s8:189,s9:208,s10:227,s11:246,s12:265,s13:284,s14:303,s15:322,s16:341,s17:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[18]} run data modify entity @s data.gomoku.win append value 18
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:36,s1:54,s2:72,s3:90,s4:108,s5:126,s6:144,s7:162,s8:180,s9:198,s10:216,s11:234,s12:252,s13:270,s14:288,s15:306,s16:324,s17:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[18]} run data modify entity @s data.gomoku.win append value 18
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:36,s1:54,s2:72,s3:90,s4:108,s5:126,s6:144,s7:162,s8:180,s9:198,s10:216,s11:234,s12:252,s13:270,s14:288,s15:306,s16:324,s17:342}
