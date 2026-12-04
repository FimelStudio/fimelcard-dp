# 玩家直接调用：中止同维度 8 格内最近的斗地主对局，保留牌桌并返回大厅。
execute unless entity @s[type=minecraft:player] run return fail
# 原中文：["[斗地主] ","同维度 8 格内没有正在运行的斗地主牌桌。"]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=dd.controller,distance=..8,sort=nearest,limit=1] run tellraw @s [{"translate":"fimel_card.game.10.doudizhu.admin.abort.text_001","fallback":"[斗地主] ",color:'gold'},{"translate":"fimel_card.game.10.doudizhu.admin.abort.text_002","fallback":"同维度 8 格内没有正在运行的斗地主牌桌。",color:'red'}]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=dd.controller,distance=..8,sort=nearest,limit=1] run return fail
execute as @e[type=minecraft:marker,tag=ct.controller,tag=dd.controller,distance=..8,sort=nearest,limit=1] at @s run function doudizhu:game/abort
