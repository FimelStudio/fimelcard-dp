function sanguosha:rules/zone
execute if score #legal sgs_ctx matches 0 run return 0
function sanguosha:ext/black_trick
# 原中文：["帷幕：贾诩不能成为黑色锦囊的目标。"]
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"translate":"fimel_card.game.24.sanguosha.rules.kind_8.text_001","fallback":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
