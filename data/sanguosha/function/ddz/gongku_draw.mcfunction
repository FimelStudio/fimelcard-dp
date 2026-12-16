execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:2}
# 原中文：["[三国杀] ","因农民队友阵亡，发动【共苦】摸两张牌。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.ddz.gongku_draw.text_001","fallback":"[三国杀] ","color":"gold"},{"nbt":"data.sgs.name","entity":"@e[type=minecraft:marker,tag=sgs.actor,limit=1]","interpret":true},{"translate":"fimel_card.game.24.sanguosha.ddz.gongku_draw.text_002","fallback":"因农民队友阵亡，发动【共苦】摸两张牌。","color":"yellow"}]
