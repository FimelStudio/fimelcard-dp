execute unless score #b131 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/17 {key:"left",s0:130,s1:129,s2:128,s3:127,s4:126,s5:125,s6:124,s7:123,s8:122,s9:121,s10:120,s11:119,s12:118,s13:117,s14:116,s15:115,s16:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[131]} run data modify entity @s data.gomoku.win append value 131
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/17 {key:"left",s0:130,s1:129,s2:128,s3:127,s4:126,s5:125,s6:124,s7:123,s8:122,s9:121,s10:120,s11:119,s12:118,s13:117,s14:116,s15:115,s16:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:112,s1:93,s2:74,s3:55,s4:36,s5:17}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:150,s1:169,s2:188,s3:207,s4:226,s5:245,s6:264,s7:283,s8:302,s9:321,s10:340,s11:359}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[131]} run data modify entity @s data.gomoku.win append value 131
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:112,s1:93,s2:74,s3:55,s4:36,s5:17}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:150,s1:169,s2:188,s3:207,s4:226,s5:245,s6:264,s7:283,s8:302,s9:321,s10:340,s11:359}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:111,s1:91,s2:71,s3:51,s4:31,s5:11}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:151}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[131]} run data modify entity @s data.gomoku.win append value 131
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:111,s1:91,s2:71,s3:51,s4:31,s5:11}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:151}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:149,s1:167,s2:185,s3:203,s4:221,s5:239,s6:257,s7:275,s8:293,s9:311,s10:329,s11:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/1 {key:"right",s0:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[131]} run data modify entity @s data.gomoku.win append value 131
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:149,s1:167,s2:185,s3:203,s4:221,s5:239,s6:257,s7:275,s8:293,s9:311,s10:329,s11:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/1 {key:"right",s0:113}
