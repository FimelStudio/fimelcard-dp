scoreboard players operation #dc_visual_id dc_ctx = @s dc_id
execute as @e[tag=dc.telegraph] if score @s dc_id = #dc_visual_id dc_ctx run kill @s
data modify storage decrypto:table text set value [{text:"",color:"black",bold:0b}]
data modify storage decrypto:table offset set value 0.405d
execute if score @s dc_mode matches 4 run data modify storage decrypto:table offset set value 0.7425d
data modify storage decrypto:table text append value {"text":"\n  ── 红队电报 ──  \n","color":"dark_red","bold":true}
data modify storage decrypto:table text append value {text:"  "}
execute if data entity @s data.decrypto.sync.white.clues[0] run data modify storage decrypto:table text append from entity @s data.decrypto.sync.white.clues[0]
execute unless data entity @s data.decrypto.sync.white.clues run data modify storage decrypto:table text append value {text:"加密超时",color:"dark_red"}
data modify storage decrypto:table text append value {text:"  \n"}
data modify storage decrypto:table text append value {text:"  "}
execute if data entity @s data.decrypto.sync.white.clues[1] run data modify storage decrypto:table text append from entity @s data.decrypto.sync.white.clues[1]
data modify storage decrypto:table text append value {text:"  \n"}
data modify storage decrypto:table text append value {text:"  "}
execute if data entity @s data.decrypto.sync.white.clues[2] run data modify storage decrypto:table text append from entity @s data.decrypto.sync.white.clues[2]
data modify storage decrypto:table text append value {text:"  \n"}
execute if score @s dc_mode matches 4 run data modify storage decrypto:table text append value {"text":"\n  ── 蓝队电报 ──  \n","color":"dark_blue","bold":true}
execute if score @s dc_mode matches 4 run data modify storage decrypto:table text append value {text:"  "}
execute if score @s dc_mode matches 4 run execute if data entity @s data.decrypto.sync.black.clues[0] run data modify storage decrypto:table text append from entity @s data.decrypto.sync.black.clues[0]
execute if score @s dc_mode matches 4 run execute unless data entity @s data.decrypto.sync.black.clues run data modify storage decrypto:table text append value {text:"加密超时",color:"dark_red"}
execute if score @s dc_mode matches 4 run data modify storage decrypto:table text append value {text:"  \n"}
execute if score @s dc_mode matches 4 run data modify storage decrypto:table text append value {text:"  "}
execute if score @s dc_mode matches 4 run execute if data entity @s data.decrypto.sync.black.clues[1] run data modify storage decrypto:table text append from entity @s data.decrypto.sync.black.clues[1]
execute if score @s dc_mode matches 4 run data modify storage decrypto:table text append value {text:"  \n"}
execute if score @s dc_mode matches 4 run data modify storage decrypto:table text append value {text:"  "}
execute if score @s dc_mode matches 4 run execute if data entity @s data.decrypto.sync.black.clues[2] run data modify storage decrypto:table text append from entity @s data.decrypto.sync.black.clues[2]
execute if score @s dc_mode matches 4 run data modify storage decrypto:table text append value {text:"  \n"}
function decrypto:table/spawn_telegram with storage decrypto:table
execute as @e[tag=dc.visual_new] run scoreboard players operation @s dc_id = #dc_visual_id dc_ctx
tag @e[tag=dc.visual_new] remove dc.visual_new
