kill @e[type=minecraft:item_display,tag=sgs.name_resolver]
summon minecraft:item_display ~ ~ ~ {Tags:["sgs.name_resolver"],view_range:0f}
loot replace entity @e[type=minecraft:item_display,tag=sgs.name_resolver,limit=1] contents loot sanguosha:player_name
data modify storage sanguosha:runtime name set from entity @e[type=minecraft:item_display,tag=sgs.name_resolver,limit=1] item.components."minecraft:custom_name"
kill @e[type=minecraft:item_display,tag=sgs.name_resolver,limit=1]
