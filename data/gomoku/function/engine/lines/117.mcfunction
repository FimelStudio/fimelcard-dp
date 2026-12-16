execute unless score #b117 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:116,s1:115,s2:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:118,s1:119,s2:120,s3:121,s4:122,s5:123,s6:124,s7:125,s8:126,s9:127,s10:128,s11:129,s12:130,s13:131,s14:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[117]} run data modify entity @s data.gomoku.win append value 117
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:116,s1:115,s2:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:118,s1:119,s2:120,s3:121,s4:122,s5:123,s6:124,s7:125,s8:126,s9:127,s10:128,s11:129,s12:130,s13:131,s14:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:98,s1:79,s2:60,s3:41,s4:22,s5:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:136,s1:155,s2:174,s3:193,s4:212,s5:231,s6:250,s7:269,s8:288,s9:307,s10:326,s11:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[117]} run data modify entity @s data.gomoku.win append value 117
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:98,s1:79,s2:60,s3:41,s4:22,s5:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:136,s1:155,s2:174,s3:193,s4:212,s5:231,s6:250,s7:269,s8:288,s9:307,s10:326,s11:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:97,s1:77,s2:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:137,s1:157,s2:177,s3:197,s4:217,s5:237,s6:257,s7:277,s8:297,s9:317,s10:337,s11:357}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[117]} run data modify entity @s data.gomoku.win append value 117
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:97,s1:77,s2:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:137,s1:157,s2:177,s3:197,s4:217,s5:237,s6:257,s7:277,s8:297,s9:317,s10:337,s11:357}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:135,s1:153,s2:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:99,s1:81,s2:63,s3:45,s4:27,s5:9}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[117]} run data modify entity @s data.gomoku.win append value 117
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:135,s1:153,s2:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:99,s1:81,s2:63,s3:45,s4:27,s5:9}
