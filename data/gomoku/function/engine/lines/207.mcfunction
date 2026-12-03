execute unless score #b207 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:206,s1:205,s2:204,s3:203,s4:202,s5:201,s6:200,s7:199,s8:198,s9:197,s10:196,s11:195,s12:194,s13:193,s14:192,s15:191,s16:190}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[207]} run data modify entity @s data.gomoku.win append value 207
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:206,s1:205,s2:204,s3:203,s4:202,s5:201,s6:200,s7:199,s8:198,s9:197,s10:196,s11:195,s12:194,s13:193,s14:192,s15:191,s16:190}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:208}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:188,s1:169,s2:150,s3:131,s4:112,s5:93,s6:74,s7:55,s8:36,s9:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:226,s1:245,s2:264,s3:283,s4:302,s5:321,s6:340,s7:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[207]} run data modify entity @s data.gomoku.win append value 207
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:188,s1:169,s2:150,s3:131,s4:112,s5:93,s6:74,s7:55,s8:36,s9:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:226,s1:245,s2:264,s3:283,s4:302,s5:321,s6:340,s7:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/10 {key:"left",s0:187,s1:167,s2:147,s3:127,s4:107,s5:87,s6:67,s7:47,s8:27,s9:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[207]} run data modify entity @s data.gomoku.win append value 207
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"left",s0:187,s1:167,s2:147,s3:127,s4:107,s5:87,s6:67,s7:47,s8:27,s9:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:225,s1:243,s2:261,s3:279,s4:297,s5:315,s6:333,s7:351}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[207]} run data modify entity @s data.gomoku.win append value 207
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:225,s1:243,s2:261,s3:279,s4:297,s5:315,s6:333,s7:351}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:189}
