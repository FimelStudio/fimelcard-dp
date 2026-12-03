execute unless score #b240 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:239,s1:238,s2:237,s3:236,s4:235,s5:234,s6:233,s7:232,s8:231,s9:230,s10:229,s11:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:241,s1:242,s2:243,s3:244,s4:245,s5:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[240]} run data modify entity @s data.gomoku.win append value 240
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:239,s1:238,s2:237,s3:236,s4:235,s5:234,s6:233,s7:232,s8:231,s9:230,s10:229,s11:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:241,s1:242,s2:243,s3:244,s4:245,s5:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:221,s1:202,s2:183,s3:164,s4:145,s5:126,s6:107,s7:88,s8:69,s9:50,s10:31,s11:12}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:259,s1:278,s2:297,s3:316,s4:335,s5:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[240]} run data modify entity @s data.gomoku.win append value 240
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:221,s1:202,s2:183,s3:164,s4:145,s5:126,s6:107,s7:88,s8:69,s9:50,s10:31,s11:12}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:259,s1:278,s2:297,s3:316,s4:335,s5:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:220,s1:200,s2:180,s3:160,s4:140,s5:120,s6:100,s7:80,s8:60,s9:40,s10:20,s11:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:260,s1:280,s2:300,s3:320,s4:340,s5:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[240]} run data modify entity @s data.gomoku.win append value 240
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:220,s1:200,s2:180,s3:160,s4:140,s5:120,s6:100,s7:80,s8:60,s9:40,s10:20,s11:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:260,s1:280,s2:300,s3:320,s4:340,s5:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:258,s1:276,s2:294,s3:312,s4:330,s5:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:222,s1:204,s2:186,s3:168,s4:150,s5:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[240]} run data modify entity @s data.gomoku.win append value 240
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:258,s1:276,s2:294,s3:312,s4:330,s5:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:222,s1:204,s2:186,s3:168,s4:150,s5:132}
