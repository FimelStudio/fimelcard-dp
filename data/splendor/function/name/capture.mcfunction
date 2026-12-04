# loot的set_name在玩家上下文提前解析姓名，Dialog不读取未解析的selector。
# 原中文：["未知玩家"]
data modify storage splendor:runtime name.value set value {"translate":"fimel_card.game.22.splendor.name.capture.text_001","fallback":"未知玩家"}
kill @e[type=minecraft:item_display,tag=sp.name_resolver,distance=..1,limit=1]
summon minecraft:item_display ~ ~ ~ {Tags:["sp.name_resolver"],view_range:0f,item:{id:"minecraft:paper"}}
loot replace entity @e[type=minecraft:item_display,tag=sp.name_resolver,distance=..1,sort=nearest,limit=1] contents loot splendor:player_name
data modify storage splendor:runtime name.value set from entity @e[type=minecraft:item_display,tag=sp.name_resolver,distance=..1,sort=nearest,limit=1] item.components."minecraft:custom_name"
data remove storage splendor:runtime name.value.click_event
data remove storage splendor:runtime name.value.hover_event
data remove storage splendor:runtime name.value.insertion
kill @e[type=minecraft:item_display,tag=sp.name_resolver,distance=..1,sort=nearest,limit=1]
