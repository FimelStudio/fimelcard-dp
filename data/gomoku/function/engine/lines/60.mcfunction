execute unless score #b60 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:59,s1:58,s2:57}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:61,s1:62,s2:63,s3:64,s4:65,s5:66,s6:67,s7:68,s8:69,s9:70,s10:71,s11:72,s12:73,s13:74,s14:75}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[60]} run data modify entity @s data.gomoku.win append value 60
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:59,s1:58,s2:57}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:61,s1:62,s2:63,s3:64,s4:65,s5:66,s6:67,s7:68,s8:69,s9:70,s10:71,s11:72,s12:73,s13:74,s14:75}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:41,s1:22,s2:3}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:79,s1:98,s2:117,s3:136,s4:155,s5:174,s6:193,s7:212,s8:231,s9:250,s10:269,s11:288,s12:307,s13:326,s14:345}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[60]} run data modify entity @s data.gomoku.win append value 60
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:41,s1:22,s2:3}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:79,s1:98,s2:117,s3:136,s4:155,s5:174,s6:193,s7:212,s8:231,s9:250,s10:269,s11:288,s12:307,s13:326,s14:345}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:40,s1:20,s2:0}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/15 {key:"right",s0:80,s1:100,s2:120,s3:140,s4:160,s5:180,s6:200,s7:220,s8:240,s9:260,s10:280,s11:300,s12:320,s13:340,s14:360}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[60]} run data modify entity @s data.gomoku.win append value 60
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:40,s1:20,s2:0}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"right",s0:80,s1:100,s2:120,s3:140,s4:160,s5:180,s6:200,s7:220,s8:240,s9:260,s10:280,s11:300,s12:320,s13:340,s14:360}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:78,s1:96,s2:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:42,s1:24,s2:6}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[60]} run data modify entity @s data.gomoku.win append value 60
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:78,s1:96,s2:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:42,s1:24,s2:6}
