execute unless score #b161 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:160,s1:159,s2:158,s3:157,s4:156,s5:155,s6:154,s7:153,s8:152}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:162,s1:163,s2:164,s3:165,s4:166,s5:167,s6:168,s7:169,s8:170}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[161]} run data modify entity @s data.gomoku.win append value 161
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:160,s1:159,s2:158,s3:157,s4:156,s5:155,s6:154,s7:153,s8:152}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:162,s1:163,s2:164,s3:165,s4:166,s5:167,s6:168,s7:169,s8:170}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:142,s1:123,s2:104,s3:85,s4:66,s5:47,s6:28,s7:9}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/10 {key:"right",s0:180,s1:199,s2:218,s3:237,s4:256,s5:275,s6:294,s7:313,s8:332,s9:351}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[161]} run data modify entity @s data.gomoku.win append value 161
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:142,s1:123,s2:104,s3:85,s4:66,s5:47,s6:28,s7:9}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/10 {key:"right",s0:180,s1:199,s2:218,s3:237,s4:256,s5:275,s6:294,s7:313,s8:332,s9:351}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/8 {key:"left",s0:141,s1:121,s2:101,s3:81,s4:61,s5:41,s6:21,s7:1}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:181,s1:201,s2:221,s3:241,s4:261,s5:281,s6:301,s7:321,s8:341}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[161]} run data modify entity @s data.gomoku.win append value 161
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"left",s0:141,s1:121,s2:101,s3:81,s4:61,s5:41,s6:21,s7:1}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:181,s1:201,s2:221,s3:241,s4:261,s5:281,s6:301,s7:321,s8:341}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:179,s1:197,s2:215,s3:233,s4:251,s5:269,s6:287,s7:305,s8:323}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/8 {key:"right",s0:143,s1:125,s2:107,s3:89,s4:71,s5:53,s6:35,s7:17}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[161]} run data modify entity @s data.gomoku.win append value 161
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:179,s1:197,s2:215,s3:233,s4:251,s5:269,s6:287,s7:305,s8:323}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/8 {key:"right",s0:143,s1:125,s2:107,s3:89,s4:71,s5:53,s6:35,s7:17}
