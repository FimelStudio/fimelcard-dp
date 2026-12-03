execute unless score #b113 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/18 {key:"left",s0:112,s1:111,s2:110,s3:109,s4:108,s5:107,s6:106,s7:105,s8:104,s9:103,s10:102,s11:101,s12:100,s13:99,s14:98,s15:97,s16:96,s17:95}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[113]} run data modify entity @s data.gomoku.win append value 113
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/18 {key:"left",s0:112,s1:111,s2:110,s3:109,s4:108,s5:107,s6:106,s7:105,s8:104,s9:103,s10:102,s11:101,s12:100,s13:99,s14:98,s15:97,s16:96,s17:95}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:94,s1:75,s2:56,s3:37,s4:18}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/13 {key:"right",s0:132,s1:151,s2:170,s3:189,s4:208,s5:227,s6:246,s7:265,s8:284,s9:303,s10:322,s11:341,s12:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[113]} run data modify entity @s data.gomoku.win append value 113
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:94,s1:75,s2:56,s3:37,s4:18}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"right",s0:132,s1:151,s2:170,s3:189,s4:208,s5:227,s6:246,s7:265,s8:284,s9:303,s10:322,s11:341,s12:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/5 {key:"left",s0:93,s1:73,s2:53,s3:33,s4:13}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[113]} run data modify entity @s data.gomoku.win append value 113
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/5 {key:"left",s0:93,s1:73,s2:53,s3:33,s4:13}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/13 {key:"left",s0:131,s1:149,s2:167,s3:185,s4:203,s5:221,s6:239,s7:257,s8:275,s9:293,s10:311,s11:329,s12:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[113]} run data modify entity @s data.gomoku.win append value 113
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/13 {key:"left",s0:131,s1:149,s2:167,s3:185,s4:203,s5:221,s6:239,s7:257,s8:275,s9:293,s10:311,s11:329,s12:347}
