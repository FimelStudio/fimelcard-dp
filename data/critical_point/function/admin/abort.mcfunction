# 玩家直接调用：中止同维度 8 格内最近的临界点对局，保留牌桌并返回大厅。
execute unless entity @s[type=minecraft:player] run return fail
# 原中文：["[临界点] ","同维度 8 格内没有正在运行的临界点牌桌。"]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=cp.controller,distance=..8,sort=nearest,limit=1] run tellraw @s [{"translate":"fimel_card.game.07.critical_point.admin.abort.text_001","fallback":"[临界点] ",color:'gold'},{"translate":"fimel_card.game.07.critical_point.admin.abort.text_002","fallback":"同维度 8 格内没有正在运行的临界点牌桌。",color:'red'}]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=cp.controller,distance=..8,sort=nearest,limit=1] run return fail
execute as @e[type=minecraft:marker,tag=ct.controller,tag=cp.controller,distance=..8,sort=nearest,limit=1] at @s run function critical_point:game/abort
