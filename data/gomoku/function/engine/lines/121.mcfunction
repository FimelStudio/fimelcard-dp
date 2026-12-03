execute unless score #b121 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:120,s1:119,s2:118,s3:117,s4:116,s5:115,s6:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:122,s1:123,s2:124,s3:125,s4:126,s5:127,s6:128,s7:129,s8:130,s9:131,s10:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[121]} run data modify entity @s data.gomoku.win append value 121
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:120,s1:119,s2:118,s3:117,s4:116,s5:115,s6:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:122,s1:123,s2:124,s3:125,s4:126,s5:127,s6:128,s7:129,s8:130,s9:131,s10:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:102,s1:83,s2:64,s3:45,s4:26,s5:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:140,s1:159,s2:178,s3:197,s4:216,s5:235,s6:254,s7:273,s8:292,s9:311,s10:330,s11:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[121]} run data modify entity @s data.gomoku.win append value 121
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:102,s1:83,s2:64,s3:45,s4:26,s5:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:140,s1:159,s2:178,s3:197,s4:216,s5:235,s6:254,s7:273,s8:292,s9:311,s10:330,s11:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:101,s1:81,s2:61,s3:41,s4:21,s5:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:141,s1:161,s2:181,s3:201,s4:221,s5:241,s6:261,s7:281,s8:301,s9:321,s10:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[121]} run data modify entity @s data.gomoku.win append value 121
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:101,s1:81,s2:61,s3:41,s4:21,s5:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:141,s1:161,s2:181,s3:201,s4:221,s5:241,s6:261,s7:281,s8:301,s9:321,s10:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:139,s1:157,s2:175,s3:193,s4:211,s5:229,s6:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:103,s1:85,s2:67,s3:49,s4:31,s5:13}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[121]} run data modify entity @s data.gomoku.win append value 121
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:139,s1:157,s2:175,s3:193,s4:211,s5:229,s6:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:103,s1:85,s2:67,s3:49,s4:31,s5:13}
