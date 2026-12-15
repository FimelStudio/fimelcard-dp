function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
# 原中文：["目标的判定区已经有同名延时锦囊。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges[{as_key:"supply_shortage"}] run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_20.text_001","fallback":"目标的判定区已经有同名延时锦囊。","color":"red"}}
function sanguosha:rules/distance
# 原中文：["兵粮寸断只能对距离1以内的角色使用。"]
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 14 unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"duanliang"}] if score #distance sgs_ctx matches 2.. run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_20.text_002","fallback":"兵粮寸断只能对距离1以内的角色使用。","color":"red"}}
# 原中文：["断粮只能对距离2以内的角色使用。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"duanliang"}] if score #distance sgs_ctx matches 3.. run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_20.text_003","fallback":"断粮只能对距离2以内的角色使用。","color":"red"}}
function sanguosha:ext/black_trick
# 原中文：["帷幕：贾诩不能成为黑色锦囊的目标。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_20.text_004","fallback":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
