execute unless score #b178 gm_ctx = #mover gm_ctx run return 0
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:177,s1:176,s2:175,s3:174,s4:173,s5:172,s6:171}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/11 {key:"right",s0:179,s1:180,s2:181,s3:182,s4:183,s5:184,s6:185,s7:186,s8:187,s9:188,s10:189}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[178]} run data modify entity @s data.gomoku.win append value 178
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:177,s1:176,s2:175,s3:174,s4:173,s5:172,s6:171}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/11 {key:"right",s0:179,s1:180,s2:181,s3:182,s4:183,s5:184,s6:185,s7:186,s8:187,s9:188,s10:189}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/9 {key:"left",s0:159,s1:140,s2:121,s3:102,s4:83,s5:64,s6:45,s7:26,s8:7}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:197,s1:216,s2:235,s3:254,s4:273,s5:292,s6:311,s7:330,s8:349}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[178]} run data modify entity @s data.gomoku.win append value 178
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"left",s0:159,s1:140,s2:121,s3:102,s4:83,s5:64,s6:45,s7:26,s8:7}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:197,s1:216,s2:235,s3:254,s4:273,s5:292,s6:311,s7:330,s8:349}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:158,s1:138,s2:118,s3:98,s4:78,s5:58,s6:38}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:198,s1:218,s2:238,s3:258,s4:278,s5:298,s6:318,s7:338,s8:358}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[178]} run data modify entity @s data.gomoku.win append value 178
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:158,s1:138,s2:118,s3:98,s4:78,s5:58,s6:38}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:198,s1:218,s2:238,s3:258,s4:278,s5:298,s6:318,s7:338,s8:358}
scoreboard players set #length gm_ctx 1
scoreboard players set #left gm_ctx 0
function gomoku:engine/ray_count/7 {key:"left",s0:196,s1:214,s2:232,s3:250,s4:268,s5:286,s6:304}
scoreboard players operation #length gm_ctx += #left gm_ctx
scoreboard players set #right gm_ctx 0
function gomoku:engine/ray_count/9 {key:"right",s0:160,s1:142,s2:124,s3:106,s4:88,s5:70,s6:52,s7:34,s8:16}
scoreboard players operation #length gm_ctx += #right gm_ctx
execute if score #length gm_ctx matches 5.. unless data entity @s data.gomoku{win:[178]} run data modify entity @s data.gomoku.win append value 178
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/7 {key:"left",s0:196,s1:214,s2:232,s3:250,s4:268,s5:286,s6:304}
execute if score #length gm_ctx matches 5.. run function gomoku:engine/ray_win/9 {key:"right",s0:160,s1:142,s2:124,s3:106,s4:88,s5:70,s6:52,s7:34,s8:16}
