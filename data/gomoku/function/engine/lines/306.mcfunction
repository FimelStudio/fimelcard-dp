execute unless score #b306 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:305,s1:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:307,s1:308,s2:309,s3:310,s4:311,s5:312,s6:313,s7:314,s8:315,s9:316,s10:317,s11:318,s12:319,s13:320,s14:321,s15:322}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[306]} run data modify entity @s data.gomoku.win append value 306
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:305,s1:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:307,s1:308,s2:309,s3:310,s4:311,s5:312,s6:313,s7:314,s8:315,s9:316,s10:317,s11:318,s12:319,s13:320,s14:321,s15:322}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:287,s1:268,s2:249,s3:230,s4:211,s5:192,s6:173,s7:154,s8:135,s9:116,s10:97,s11:78,s12:59,s13:40,s14:21,s15:2}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:325,s1:344}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[306]} run data modify entity @s data.gomoku.win append value 306
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:287,s1:268,s2:249,s3:230,s4:211,s5:192,s6:173,s7:154,s8:135,s9:116,s10:97,s11:78,s12:59,s13:40,s14:21,s15:2}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:325,s1:344}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:286,s1:266}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:326,s1:346}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[306]} run data modify entity @s data.gomoku.win append value 306
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:286,s1:266}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:326,s1:346}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/2 {key:"left",s0:324,s1:342}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/16 {key:"right",s0:288,s1:270,s2:252,s3:234,s4:216,s5:198,s6:180,s7:162,s8:144,s9:126,s10:108,s11:90,s12:72,s13:54,s14:36,s15:18}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[306]} run data modify entity @s data.gomoku.win append value 306
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"left",s0:324,s1:342}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"right",s0:288,s1:270,s2:252,s3:234,s4:216,s5:198,s6:180,s7:162,s8:144,s9:126,s10:108,s11:90,s12:72,s13:54,s14:36,s15:18}
