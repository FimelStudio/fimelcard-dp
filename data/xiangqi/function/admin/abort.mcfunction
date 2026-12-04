# 可直接 /function 调用；只处理同维度八格内最近的一场中国象棋。
execute unless entity @s[type=minecraft:player] run return fail
# 原中文：["[中国象棋] 同维度 8 格内没有正在运行的中国象棋牌桌。"]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=xq.controller,scores={ct_state=1},distance=..8,sort=nearest,limit=1] run tellraw @s [{"translate":"fimel_card.game.13.xiangqi.admin.abort.text_001","fallback":"[中国象棋] 同维度 8 格内没有正在运行的中国象棋牌桌。",color:'red'}]
execute unless entity @e[type=minecraft:marker,tag=ct.controller,tag=xq.controller,scores={ct_state=1},distance=..8,sort=nearest,limit=1] run return fail
execute as @e[type=minecraft:marker,tag=ct.controller,tag=xq.controller,scores={ct_state=1},distance=..8,sort=nearest,limit=1] at @s run function xiangqi:game/abort
