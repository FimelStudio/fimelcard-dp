# 玩家直接调用：中止同维度 8 格内最近的谍报风云对局，保留牌桌并返回大厅。
execute unless entity @s[type=minecraft:player] run return fail
# 原中文：["[谍报风云] ","同维度 8 格内没有正在运行的谍报风云牌桌。"]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=dc.controller,distance=..8,sort=nearest,limit=1] run tellraw @s [{"translate":"fimel_card.game.06.decrypto.admin.abort.text_001","fallback":"[谍报风云] ",color:'gold'},{"translate":"fimel_card.game.06.decrypto.admin.abort.text_002","fallback":"同维度 8 格内没有正在运行的谍报风云牌桌。",color:'red'}]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=dc.controller,distance=..8,sort=nearest,limit=1] run return fail
execute as @e[type=minecraft:marker,tag=ct.controller,tag=dc.controller,distance=..8,sort=nearest,limit=1] at @s run function decrypto:game/abort
