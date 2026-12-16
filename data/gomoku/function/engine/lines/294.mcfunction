execute unless score #b294 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:293,s1:292,s2:291,s3:290,s4:289,s5:288,s6:287,s7:286,s8:285}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:295,s1:296,s2:297,s3:298,s4:299,s5:300,s6:301,s7:302,s8:303}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[294]} run data modify entity @s data.gomoku.win append value 294
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:293,s1:292,s2:291,s3:290,s4:289,s5:288,s6:287,s7:286,s8:285}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:295,s1:296,s2:297,s3:298,s4:299,s5:300,s6:301,s7:302,s8:303}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/15 {key:"left",s0:275,s1:256,s2:237,s3:218,s4:199,s5:180,s6:161,s7:142,s8:123,s9:104,s10:85,s11:66,s12:47,s13:28,s14:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:313,s1:332,s2:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[294]} run data modify entity @s data.gomoku.win append value 294
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/15 {key:"left",s0:275,s1:256,s2:237,s3:218,s4:199,s5:180,s6:161,s7:142,s8:123,s9:104,s10:85,s11:66,s12:47,s13:28,s14:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:313,s1:332,s2:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:274,s1:254,s2:234,s3:214,s4:194,s5:174,s6:154,s7:134,s8:114}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/3 {key:"right",s0:314,s1:334,s2:354}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[294]} run data modify entity @s data.gomoku.win append value 294
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:274,s1:254,s2:234,s3:214,s4:194,s5:174,s6:154,s7:134,s8:114}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"right",s0:314,s1:334,s2:354}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/3 {key:"left",s0:312,s1:330,s2:348}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:276,s1:258,s2:240,s3:222,s4:204,s5:186,s6:168,s7:150,s8:132}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[294]} run data modify entity @s data.gomoku.win append value 294
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/3 {key:"left",s0:312,s1:330,s2:348}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:276,s1:258,s2:240,s3:222,s4:204,s5:186,s6:168,s7:150,s8:132}
