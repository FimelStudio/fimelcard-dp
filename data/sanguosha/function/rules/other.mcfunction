# 原中文：["请先瞄准目标玩家或其桌上的武将牌，或使用头颅精准选择。"]
execute unless entity @e[type=minecraft:marker,tag=sgs.target,limit=1] run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.other.text_001","fallback":"请先瞄准目标玩家或其桌上的武将牌，或使用头颅精准选择。","color":"red"}}
# 原中文：["不能对已阵亡的玩家使用这张牌。"]
execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.other.text_002","fallback":"不能对已阵亡的玩家使用这张牌。","color":"red"}}
# 原中文：["这张牌不能对自己使用。"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.other.text_003","fallback":"这张牌不能对自己使用。","color":"red"}}
return 1
