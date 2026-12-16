execute unless score #b130 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:129,s1:128,s2:127,s3:126,s4:125,s5:124,s6:123,s7:122,s8:121,s9:120,s10:119,s11:118,s12:117,s13:116,s14:115,s15:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:131,s1:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[130]} run data modify entity @s data.gomoku.win append value 130
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:129,s1:128,s2:127,s3:126,s4:125,s5:124,s6:123,s7:122,s8:121,s9:120,s10:119,s11:118,s12:117,s13:116,s14:115,s15:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:131,s1:132}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:111,s1:92,s2:73,s3:54,s4:35,s5:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/12 {key:"right",s0:149,s1:168,s2:187,s3:206,s4:225,s5:244,s6:263,s7:282,s8:301,s9:320,s10:339,s11:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[130]} run data modify entity @s data.gomoku.win append value 130
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:111,s1:92,s2:73,s3:54,s4:35,s5:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"right",s0:149,s1:168,s2:187,s3:206,s4:225,s5:244,s6:263,s7:282,s8:301,s9:320,s10:339,s11:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:110,s1:90,s2:70,s3:50,s4:30,s5:10}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:150,s1:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[130]} run data modify entity @s data.gomoku.win append value 130
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:110,s1:90,s2:70,s3:50,s4:30,s5:10}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:150,s1:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:148,s1:166,s2:184,s3:202,s4:220,s5:238,s6:256,s7:274,s8:292,s9:310,s10:328,s11:346}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:112,s1:94}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[130]} run data modify entity @s data.gomoku.win append value 130
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:148,s1:166,s2:184,s3:202,s4:220,s5:238,s6:256,s7:274,s8:292,s9:310,s10:328,s11:346}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:112,s1:94}
