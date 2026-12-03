execute unless score #b245 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:244,s1:243,s2:242,s3:241,s4:240,s5:239,s6:238,s7:237,s8:236,s9:235,s10:234,s11:233,s12:232,s13:231,s14:230,s15:229,s16:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[245]} run data modify entity @s data.gomoku.win append value 245
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:244,s1:243,s2:242,s3:241,s4:240,s5:239,s6:238,s7:237,s8:236,s9:235,s10:234,s11:233,s12:232,s13:231,s14:230,s15:229,s16:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:226,s1:207,s2:188,s3:169,s4:150,s5:131,s6:112,s7:93,s8:74,s9:55,s10:36,s11:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:264,s1:283,s2:302,s3:321,s4:340,s5:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[245]} run data modify entity @s data.gomoku.win append value 245
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:226,s1:207,s2:188,s3:169,s4:150,s5:131,s6:112,s7:93,s8:74,s9:55,s10:36,s11:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:264,s1:283,s2:302,s3:321,s4:340,s5:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:225,s1:205,s2:185,s3:165,s4:145,s5:125,s6:105,s7:85,s8:65,s9:45,s10:25,s11:5}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:265}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[245]} run data modify entity @s data.gomoku.win append value 245
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:225,s1:205,s2:185,s3:165,s4:145,s5:125,s6:105,s7:85,s8:65,s9:45,s10:25,s11:5}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:265}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:263,s1:281,s2:299,s3:317,s4:335,s5:353}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[245]} run data modify entity @s data.gomoku.win append value 245
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:263,s1:281,s2:299,s3:317,s4:335,s5:353}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:227}
