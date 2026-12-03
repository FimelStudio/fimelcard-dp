execute unless score #b350 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:349,s1:348,s2:347,s3:346,s4:345,s5:344,s6:343,s7:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:351,s1:352,s2:353,s3:354,s4:355,s5:356,s6:357,s7:358,s8:359,s9:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[350]} run data modify entity @s data.gomoku.win append value 350
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:349,s1:348,s2:347,s3:346,s4:345,s5:344,s6:343,s7:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:351,s1:352,s2:353,s3:354,s4:355,s5:356,s6:357,s7:358,s8:359,s9:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:331,s1:312,s2:293,s3:274,s4:255,s5:236,s6:217,s7:198,s8:179,s9:160,s10:141,s11:122,s12:103,s13:84,s14:65,s15:46,s16:27,s17:8}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[350]} run data modify entity @s data.gomoku.win append value 350
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:331,s1:312,s2:293,s3:274,s4:255,s5:236,s6:217,s7:198,s8:179,s9:160,s10:141,s11:122,s12:103,s13:84,s14:65,s15:46,s16:27,s17:8}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:330,s1:310,s2:290,s3:270,s4:250,s5:230,s6:210,s7:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[350]} run data modify entity @s data.gomoku.win append value 350
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:330,s1:310,s2:290,s3:270,s4:250,s5:230,s6:210,s7:190}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:332,s1:314,s2:296,s3:278,s4:260,s5:242,s6:224,s7:206,s8:188,s9:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[350]} run data modify entity @s data.gomoku.win append value 350
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:332,s1:314,s2:296,s3:278,s4:260,s5:242,s6:224,s7:206,s8:188,s9:170}
