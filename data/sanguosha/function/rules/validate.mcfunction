scoreboard players set #legal sgs_ctx 1
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return run function sanguosha:rules/fail {"text":{"text":"本局尚未开始或已经结束。","color":"red"}}
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return run function sanguosha:rules/fail {"text":{"text":"你已阵亡，不能继续出牌。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:rules/fail {"text":{"text":"请先完成当前的响应或技能选择。","color":"red"}}
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0] run return run function sanguosha:rules/fail {"text":{"text":"正在结算上一张牌，请稍候。","color":"red"}}
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 run return run function sanguosha:rules/fail {"text":{"text":"现在不是出牌阶段。","color":"red"}}
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run return run function sanguosha:rules/fail {"text":{"text":"还没有轮到你的回合。","color":"red"}}
$function sanguosha:rules/kind_$(kind) with storage sanguosha:runtime frame
