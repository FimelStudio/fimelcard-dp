scoreboard players set #legal sgs_ctx 1
# 原中文：["本局尚未开始或已经结束。"]
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.validate.text_001","fallback":"本局尚未开始或已经结束。","color":"red"}}
# 原中文：["你已阵亡，不能继续出牌。"]
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.validate.text_002","fallback":"你已阵亡，不能继续出牌。","color":"red"}}
# 原中文：["请先完成当前的响应或技能选择。"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.validate.text_003","fallback":"请先完成当前的响应或技能选择。","color":"red"}}
# 原中文：["正在结算上一张牌，请稍候。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0] run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.validate.text_004","fallback":"正在结算上一张牌，请稍候。","color":"red"}}
# 原中文：["现在不是出牌阶段。"]
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.validate.text_005","fallback":"现在不是出牌阶段。","color":"red"}}
# 原中文：["还没有轮到你的回合。"]
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.validate.text_006","fallback":"还没有轮到你的回合。","color":"red"}}
$function sanguosha:rules/kind_$(kind) with storage sanguosha:runtime frame
