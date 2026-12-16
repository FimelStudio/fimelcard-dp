execute unless score #b47 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:46,s1:45,s2:44,s3:43,s4:42,s5:41,s6:40,s7:39,s8:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:48,s1:49,s2:50,s3:51,s4:52,s5:53,s6:54,s7:55,s8:56}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[47]} run data modify entity @s data.gomoku.win append value 47
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:46,s1:45,s2:44,s3:43,s4:42,s5:41,s6:40,s7:39,s8:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:48,s1:49,s2:50,s3:51,s4:52,s5:53,s6:54,s7:55,s8:56}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:28,s1:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:66,s1:85,s2:104,s3:123,s4:142,s5:161,s6:180,s7:199,s8:218,s9:237,s10:256,s11:275,s12:294,s13:313,s14:332,s15:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[47]} run data modify entity @s data.gomoku.win append value 47
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:28,s1:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:66,s1:85,s2:104,s3:123,s4:142,s5:161,s6:180,s7:199,s8:218,s9:237,s10:256,s11:275,s12:294,s13:313,s14:332,s15:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:27,s1:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:67,s1:87,s2:107,s3:127,s4:147,s5:167,s6:187,s7:207,s8:227}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[47]} run data modify entity @s data.gomoku.win append value 47
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:27,s1:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:67,s1:87,s2:107,s3:127,s4:147,s5:167,s6:187,s7:207,s8:227}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:65,s1:83,s2:101,s3:119,s4:137,s5:155,s6:173,s7:191,s8:209}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:29,s1:11}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[47]} run data modify entity @s data.gomoku.win append value 47
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:65,s1:83,s2:101,s3:119,s4:137,s5:155,s6:173,s7:191,s8:209}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:29,s1:11}
