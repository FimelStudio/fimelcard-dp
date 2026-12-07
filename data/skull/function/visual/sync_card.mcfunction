tag @e[tag=sk.current_visual] remove sk.current_visual
$execute as @e[type=minecraft:item_display,tag=sk.visual,nbt={data:{skull_visual:{seat:$(seat),slot:$(slot)}}}] if score @s sk_id = #visual_table sk_ctx run tag @s add sk.current_visual
execute as @e[tag=sk.current_visual] run function skull:visual/update_card with storage skull:visual card
$execute unless entity @e[tag=sk.current_visual] positioned ~$(x) ~$(y) ~$(z) summon minecraft:item_display run function skull:visual/entity with storage skull:visual card
tag @e[tag=sk.current_visual] remove sk.current_visual
