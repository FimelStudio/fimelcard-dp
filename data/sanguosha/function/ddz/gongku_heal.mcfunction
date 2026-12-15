execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp >= @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp run return run function sanguosha:ddz/gongku_draw
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:health/heal {n:1}
# 原中文：["[三国杀] ","因农民队友阵亡，发动【共苦】回复1点体力。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.ddz.gongku_heal.text_001","fallback":"[三国杀] ","color":"gold"},{"nbt":"data.sgs.name","entity":"@e[type=minecraft:marker,tag=sgs.actor,limit=1]","interpret":true},{"translate":"fimel_card.game.24.sanguosha.ddz.gongku_heal.text_002","fallback":"因农民队友阵亡，发动【共苦】回复1点体力。","color":"yellow"}]
