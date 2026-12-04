# 玩家直接调用：中止同维度 8 格内最近的问非所答对局，保留牌桌并返回大厅。
execute unless entity @s[type=minecraft:player] run return fail
# 原中文：["[问非所答] ","同维度 8 格内没有正在运行的问非所答牌桌。"]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=wq.controller,distance=..8,sort=nearest,limit=1] run tellraw @s [{"translate":"fimel_card.game.08.wenfei.admin.abort.text_001","fallback":"[问非所答] ",color:'gold'},{"translate":"fimel_card.game.08.wenfei.admin.abort.text_002","fallback":"同维度 8 格内没有正在运行的问非所答牌桌。",color:'red'}]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=wq.controller,distance=..8,sort=nearest,limit=1] run return fail
execute as @e[type=minecraft:marker,tag=ct.controller,tag=wq.controller,distance=..8,sort=nearest,limit=1] at @s run function wenfei:game/abort
