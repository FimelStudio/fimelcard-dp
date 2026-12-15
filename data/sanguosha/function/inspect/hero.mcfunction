execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.hero.key run return 0
data modify storage sanguosha:visual hero set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.hero
function sanguosha:inspect/hero_image with storage sanguosha:visual hero
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run function sanguosha:inspect/own_skills with storage sanguosha:visual hero
# 原中文：["发动丈八蛇矛"]
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"spear"} run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.inspect.hero.text_001","fallback":"发动丈八蛇矛","color":"yellow"},"code":399}
# 原中文：["方天画戟 · 额外目标"]
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"halberd"} run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.inspect.hero.text_002","fallback":"方天画戟 · 额外目标","color":"yellow"},"code":398}
# 原中文：["打开完整手牌"]
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.inspect.hero.text_003","fallback":"打开完整手牌","color":"yellow"},"code":19}
# 原中文：["结束出牌阶段"]
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_seat if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.inspect.hero.text_004","fallback":"结束出牌阶段","color":"yellow"},"code":12}
function sanguosha:ui/show with storage sanguosha:ui dialog
