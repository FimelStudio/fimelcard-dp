# 原中文：["请指定一名有手牌的角色。"]
execute unless entity @e[type=minecraft:marker,tag=sgs.target,limit=1] run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_17.text_001","fallback":"请指定一名有手牌的角色。","color":"red"}}
# 原中文：["目标已经阵亡。"]
execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_17.text_002","fallback":"目标已经阵亡。","color":"red"}}
# 原中文：["目标没有手牌，不能使用火攻。"]
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_17.text_003","fallback":"目标没有手牌，不能使用火攻。","color":"red"}}
function sanguosha:ext/black_trick
# 原中文：["帷幕：贾诩不能成为黑色锦囊的目标。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_17.text_004","fallback":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
