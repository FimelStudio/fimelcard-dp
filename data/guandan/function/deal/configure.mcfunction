# 原中文：["掼蛋"]
$item replace entity @e[type=minecraft:item,tag=ct.new_dealt_card,distance=..2,limit=1] contents with minecraft:paper[minecraft:item_model="card:poker/back",minecraft:item_name={"translate":"fimel_card.game.18.guandan.items.text_001","fallback":"掼蛋"},minecraft:custom_data={guandan:{visual:1b,table:$(table)}},minecraft:max_stack_size=1]
tag @e[type=minecraft:item,tag=ct.new_dealt_card,distance=..2,limit=1] add ct.visual_only
