# 原中文：["未知玩家"]
data modify storage guandan:name resolved set value {"translate":"fimel_card.game.18.guandan.name.resolve.text_001","fallback":"未知玩家"}
kill @e[type=minecraft:item_display,tag=gd.name_resolver,distance=..1,limit=1]
summon minecraft:item_display ~ ~ ~ {Tags:["gd.name_resolver"],view_range:0f,item:{id:"minecraft:paper"}}
loot replace entity @e[type=minecraft:item_display,tag=gd.name_resolver,distance=..1,sort=nearest,limit=1] contents loot guandan:player_name
data modify storage guandan:name resolved set from entity @e[type=minecraft:item_display,tag=gd.name_resolver,distance=..1,sort=nearest,limit=1] item.components."minecraft:custom_name"
data remove storage guandan:name resolved.click_event
data remove storage guandan:name resolved.hover_event
data remove storage guandan:name resolved.insertion
kill @e[type=minecraft:item_display,tag=gd.name_resolver,distance=..1,sort=nearest,limit=1]
