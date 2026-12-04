# 玩家直接调用：中止同维度 8 格内最近的骷髅牌对局，保留牌桌并返回大厅。
execute unless entity @s[type=minecraft:player] run return fail
# 原中文：["[骷髅牌] ","同维度 8 格内没有正在运行《骷髅牌》的牌桌。"]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=sk.controller,distance=..8,sort=nearest,limit=1] run tellraw @s [{"translate":"fimel_card.game.09.skull.admin.abort.text_001","fallback":"[骷髅牌] ",color:'gold'},{"translate":"fimel_card.game.09.skull.admin.abort.text_002","fallback":"同维度 8 格内没有正在运行《骷髅牌》的牌桌。",color:'red'}]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=sk.controller,distance=..8,sort=nearest,limit=1] run return fail
execute as @e[type=minecraft:marker,tag=ct.controller,tag=sk.controller,distance=..8,sort=nearest,limit=1] at @s run function skull:game/abort
