execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:2}
tellraw @a[tag=sgs.audience] [{"text":"[三国杀] ","color":"gold"},{"nbt":"data.sgs.name","entity":"@e[type=minecraft:marker,tag=sgs.actor,limit=1]","interpret":true},{"text":"因农民队友阵亡，发动【共苦】摸两张牌。","color":"yellow"}]
