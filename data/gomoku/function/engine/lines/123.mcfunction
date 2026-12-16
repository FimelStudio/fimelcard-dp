execute unless score #b123 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:122,s1:121,s2:120,s3:119,s4:118,s5:117,s6:116,s7:115,s8:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:124,s1:125,s2:126,s3:127,s4:128,s5:129,s6:130,s7:131,s8:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[123]} run data modify entity @s data.gomoku.win append value 123
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:122,s1:121,s2:120,s3:119,s4:118,s5:117,s6:116,s7:115,s8:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:124,s1:125,s2:126,s3:127,s4:128,s5:129,s6:130,s7:131,s8:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:104,s1:85,s2:66,s3:47,s4:28,s5:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:142,s1:161,s2:180,s3:199,s4:218,s5:237,s6:256,s7:275,s8:294,s9:313,s10:332,s11:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[123]} run data modify entity @s data.gomoku.win append value 123
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:104,s1:85,s2:66,s3:47,s4:28,s5:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:142,s1:161,s2:180,s3:199,s4:218,s5:237,s6:256,s7:275,s8:294,s9:313,s10:332,s11:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:103,s1:83,s2:63,s3:43,s4:23,s5:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:143,s1:163,s2:183,s3:203,s4:223,s5:243,s6:263,s7:283,s8:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[123]} run data modify entity @s data.gomoku.win append value 123
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:103,s1:83,s2:63,s3:43,s4:23,s5:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:143,s1:163,s2:183,s3:203,s4:223,s5:243,s6:263,s7:283,s8:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:141,s1:159,s2:177,s3:195,s4:213,s5:231,s6:249,s7:267,s8:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:105,s1:87,s2:69,s3:51,s4:33,s5:15}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[123]} run data modify entity @s data.gomoku.win append value 123
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:141,s1:159,s2:177,s3:195,s4:213,s5:231,s6:249,s7:267,s8:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:105,s1:87,s2:69,s3:51,s4:33,s5:15}
