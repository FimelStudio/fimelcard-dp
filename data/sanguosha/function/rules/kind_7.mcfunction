function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
# 原中文：["诸葛亮没有手牌，空城使其不能成为决斗的目标。"]
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_7.text_001","fallback":"诸葛亮没有手牌，空城使其不能成为决斗的目标。","color":"red"}}
function sanguosha:ext/black_trick
# 原中文：["帷幕：贾诩不能成为黑色锦囊的目标。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_7.text_002","fallback":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
