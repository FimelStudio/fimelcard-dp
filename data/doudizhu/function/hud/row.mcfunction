scoreboard players operation #hud_owner dd_ctx = @s dd_seat
scoreboard players set #hud_count dd_ctx 0
execute as @e[tag=dd.card] if score @s dd_id = #hud_table dd_ctx if score @s dd_owner = #hud_owner dd_ctx run scoreboard players add #hud_count dd_ctx 1
execute store result storage doudizhu:hud count int 1 run scoreboard players get #hud_count dd_ctx
# 原中文：["测试人机"]
data modify storage doudizhu:hud name set value {"translate":"fimel_card.game.10.doudizhu.hud.row.text_001","fallback":"测试人机"}
execute if entity @s[tag=dd.bot] run data modify storage doudizhu:hud name set from entity @s CustomName
execute if entity @s[type=minecraft:player] run function hanabi:name/resolve
execute if entity @s[type=minecraft:player] run data modify storage doudizhu:hud name set from storage hanabi:name resolved
function cardtable:i18n/call {"fn":"doudizhu:hud/row_text","source":"storage","target":"doudizhu:hud","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
data modify storage fimel_title:io font set value "minecraft:default_mod"
data modify storage fimel_title:io neg_font set value "minecraft:default_neg"
data modify storage fimel_title:io x set value 8.0d
data modify storage fimel_title:io dx set value 0.0d
data modify storage fimel_title:io dy set value 0.0d
data modify storage fimel_title:io align set value "left"
data modify storage fimel_title:io origin set value "up-left"
# 下家以屏幕右上角为锚点，姓名和两行牌面统一右对齐。
execute if score #hud_owner dd_ctx = #hud_down dd_ctx run data modify storage fimel_title:io x set value -8.0d
execute if score #hud_owner dd_ctx = #hud_down dd_ctx run data modify storage fimel_title:io align set value "right"
execute if score #hud_owner dd_ctx = #hud_down dd_ctx run data modify storage fimel_title:io origin set value "up-right"
function fimel_title:new_text

execute store result storage doudizhu:hud seat int 1 run scoreboard players get @s dd_seat
function doudizhu:hud/read_play with storage doudizhu:hud
function doudizhu:hud/play_images
