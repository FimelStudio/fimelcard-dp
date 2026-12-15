execute if entity @s[type=minecraft:marker,tag=ct.controller,scores={ct_game=24}] run return run function sanguosha:game/abort
# 原中文：["[三国杀] 同维度8格内没有进行中的三国杀。"]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,scores={ct_game=24,ct_state=1},distance=..8] run tellraw @s {"translate":"fimel_card.game.24.sanguosha.admin.abort.text_001","fallback":"[三国杀] 同维度8格内没有进行中的三国杀。",color:"yellow"}
execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_game=24,ct_state=1},sort=nearest,limit=1,distance=..8] at @s run function sanguosha:game/abort
