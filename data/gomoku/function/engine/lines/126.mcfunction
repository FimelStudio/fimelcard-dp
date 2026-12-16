execute unless score #b126 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:125,s1:124,s2:123,s3:122,s4:121,s5:120,s6:119,s7:118,s8:117,s9:116,s10:115,s11:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:127,s1:128,s2:129,s3:130,s4:131,s5:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[126]} run data modify entity @s data.gomoku.win append value 126
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:125,s1:124,s2:123,s3:122,s4:121,s5:120,s6:119,s7:118,s8:117,s9:116,s10:115,s11:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:127,s1:128,s2:129,s3:130,s4:131,s5:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:107,s1:88,s2:69,s3:50,s4:31,s5:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:145,s1:164,s2:183,s3:202,s4:221,s5:240,s6:259,s7:278,s8:297,s9:316,s10:335,s11:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[126]} run data modify entity @s data.gomoku.win append value 126
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:107,s1:88,s2:69,s3:50,s4:31,s5:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:145,s1:164,s2:183,s3:202,s4:221,s5:240,s6:259,s7:278,s8:297,s9:316,s10:335,s11:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:106,s1:86,s2:66,s3:46,s4:26,s5:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:146,s1:166,s2:186,s3:206,s4:226,s5:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[126]} run data modify entity @s data.gomoku.win append value 126
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:106,s1:86,s2:66,s3:46,s4:26,s5:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:146,s1:166,s2:186,s3:206,s4:226,s5:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:144,s1:162,s2:180,s3:198,s4:216,s5:234,s6:252,s7:270,s8:288,s9:306,s10:324,s11:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:108,s1:90,s2:72,s3:54,s4:36,s5:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[126]} run data modify entity @s data.gomoku.win append value 126
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:144,s1:162,s2:180,s3:198,s4:216,s5:234,s6:252,s7:270,s8:288,s9:306,s10:324,s11:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:108,s1:90,s2:72,s3:54,s4:36,s5:18}
