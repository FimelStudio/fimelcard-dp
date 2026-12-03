execute unless score #b221 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:220,s1:219,s2:218,s3:217,s4:216,s5:215,s6:214,s7:213,s8:212,s9:211,s10:210,s11:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:222,s1:223,s2:224,s3:225,s4:226,s5:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[221]} run data modify entity @s data.gomoku.win append value 221
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:220,s1:219,s2:218,s3:217,s4:216,s5:215,s6:214,s7:213,s8:212,s9:211,s10:210,s11:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:222,s1:223,s2:224,s3:225,s4:226,s5:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:202,s1:183,s2:164,s3:145,s4:126,s5:107,s6:88,s7:69,s8:50,s9:31,s10:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/7 {key:"right",s0:240,s1:259,s2:278,s3:297,s4:316,s5:335,s6:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[221]} run data modify entity @s data.gomoku.win append value 221
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:202,s1:183,s2:164,s3:145,s4:126,s5:107,s6:88,s7:69,s8:50,s9:31,s10:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"right",s0:240,s1:259,s2:278,s3:297,s4:316,s5:335,s6:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/11 {key:"left",s0:201,s1:181,s2:161,s3:141,s4:121,s5:101,s6:81,s7:61,s8:41,s9:21,s10:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:241,s1:261,s2:281,s3:301,s4:321,s5:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[221]} run data modify entity @s data.gomoku.win append value 221
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"left",s0:201,s1:181,s2:161,s3:141,s4:121,s5:101,s6:81,s7:61,s8:41,s9:21,s10:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:241,s1:261,s2:281,s3:301,s4:321,s5:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:239,s1:257,s2:275,s3:293,s4:311,s5:329,s6:347}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:203,s1:185,s2:167,s3:149,s4:131,s5:113}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[221]} run data modify entity @s data.gomoku.win append value 221
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:239,s1:257,s2:275,s3:293,s4:311,s5:329,s6:347}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:203,s1:185,s2:167,s3:149,s4:131,s5:113}
