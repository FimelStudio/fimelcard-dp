execute unless score #b307 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:306,s1:305,s2:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:308,s1:309,s2:310,s3:311,s4:312,s5:313,s6:314,s7:315,s8:316,s9:317,s10:318,s11:319,s12:320,s13:321,s14:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[307]} run data modify entity @s data.gomoku.win append value 307
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:306,s1:305,s2:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:308,s1:309,s2:310,s3:311,s4:312,s5:313,s6:314,s7:315,s8:316,s9:317,s10:318,s11:319,s12:320,s13:321,s14:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:288,s1:269,s2:250,s3:231,s4:212,s5:193,s6:174,s7:155,s8:136,s9:117,s10:98,s11:79,s12:60,s13:41,s14:22,s15:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:326,s1:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[307]} run data modify entity @s data.gomoku.win append value 307
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:288,s1:269,s2:250,s3:231,s4:212,s5:193,s6:174,s7:155,s8:136,s9:117,s10:98,s11:79,s12:60,s13:41,s14:22,s15:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:326,s1:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:287,s1:267,s2:247}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:327,s1:347}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[307]} run data modify entity @s data.gomoku.win append value 307
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:287,s1:267,s2:247}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:327,s1:347}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:325,s1:343}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:289,s1:271,s2:253,s3:235,s4:217,s5:199,s6:181,s7:163,s8:145,s9:127,s10:109,s11:91,s12:73,s13:55,s14:37}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[307]} run data modify entity @s data.gomoku.win append value 307
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:325,s1:343}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:289,s1:271,s2:253,s3:235,s4:217,s5:199,s6:181,s7:163,s8:145,s9:127,s10:109,s11:91,s12:73,s13:55,s14:37}
