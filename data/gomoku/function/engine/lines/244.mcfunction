execute unless score #b244 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/16 {key:"left",s0:243,s1:242,s2:241,s3:240,s4:239,s5:238,s6:237,s7:236,s8:235,s9:234,s10:233,s11:232,s12:231,s13:230,s14:229,s15:228}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:245,s1:246}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[244]} run data modify entity @s data.gomoku.win append value 244
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/16 {key:"left",s0:243,s1:242,s2:241,s3:240,s4:239,s5:238,s6:237,s7:236,s8:235,s9:234,s10:233,s11:232,s12:231,s13:230,s14:229,s15:228}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:245,s1:246}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:225,s1:206,s2:187,s3:168,s4:149,s5:130,s6:111,s7:92,s8:73,s9:54,s10:35,s11:16}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/6 {key:"right",s0:263,s1:282,s2:301,s3:320,s4:339,s5:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[244]} run data modify entity @s data.gomoku.win append value 244
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:225,s1:206,s2:187,s3:168,s4:149,s5:130,s6:111,s7:92,s8:73,s9:54,s10:35,s11:16}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"right",s0:263,s1:282,s2:301,s3:320,s4:339,s5:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/12 {key:"left",s0:224,s1:204,s2:184,s3:164,s4:144,s5:124,s6:104,s7:84,s8:64,s9:44,s10:24,s11:4}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:264,s1:284}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[244]} run data modify entity @s data.gomoku.win append value 244
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/12 {key:"left",s0:224,s1:204,s2:184,s3:164,s4:144,s5:124,s6:104,s7:84,s8:64,s9:44,s10:24,s11:4}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:264,s1:284}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/6 {key:"left",s0:262,s1:280,s2:298,s3:316,s4:334,s5:352}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/2 {key:"right",s0:226,s1:208}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[244]} run data modify entity @s data.gomoku.win append value 244
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/6 {key:"left",s0:262,s1:280,s2:298,s3:316,s4:334,s5:352}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/2 {key:"right",s0:226,s1:208}
