function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
# 原中文：["目标的判定区已经有同名延时锦囊。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges[{as_key:"indulgence"}] run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_19.text_001","fallback":"目标的判定区已经有同名延时锦囊。","color":"red"}}
# 原中文：["陆逊的谦逊使其不能成为乐不思蜀的目标。"]
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 21 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_19.text_002","fallback":"陆逊的谦逊使其不能成为乐不思蜀的目标。","color":"red"}}
function sanguosha:ext/black_trick
# 原中文：["帷幕：贾诩不能成为黑色锦囊的目标。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_19.text_003","fallback":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
