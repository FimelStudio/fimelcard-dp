execute unless score #b120 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:119,s1:118,s2:117,s3:116,s4:115,s5:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:121,s1:122,s2:123,s3:124,s4:125,s5:126,s6:127,s7:128,s8:129,s9:130,s10:131,s11:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[120]} run data modify entity @s data.gomoku.win append value 120
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:119,s1:118,s2:117,s3:116,s4:115,s5:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:121,s1:122,s2:123,s3:124,s4:125,s5:126,s6:127,s7:128,s8:129,s9:130,s10:131,s11:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:101,s1:82,s2:63,s3:44,s4:25,s5:6}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:139,s1:158,s2:177,s3:196,s4:215,s5:234,s6:253,s7:272,s8:291,s9:310,s10:329,s11:348}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[120]} run data modify entity @s data.gomoku.win append value 120
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:101,s1:82,s2:63,s3:44,s4:25,s5:6}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:139,s1:158,s2:177,s3:196,s4:215,s5:234,s6:253,s7:272,s8:291,s9:310,s10:329,s11:348}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:100,s1:80,s2:60,s3:40,s4:20,s5:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:140,s1:160,s2:180,s3:200,s4:220,s5:240,s6:260,s7:280,s8:300,s9:320,s10:340,s11:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[120]} run data modify entity @s data.gomoku.win append value 120
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:100,s1:80,s2:60,s3:40,s4:20,s5:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:140,s1:160,s2:180,s3:200,s4:220,s5:240,s6:260,s7:280,s8:300,s9:320,s10:340,s11:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:138,s1:156,s2:174,s3:192,s4:210,s5:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:102,s1:84,s2:66,s3:48,s4:30,s5:12}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[120]} run data modify entity @s data.gomoku.win append value 120
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:138,s1:156,s2:174,s3:192,s4:210,s5:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:102,s1:84,s2:66,s3:48,s4:30,s5:12}
