function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges[{as_key:"indulgence"}] run return run function sanguosha:rules/fail {"text":{"text":"目标的判定区已经有同名延时锦囊。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 21 run return run function sanguosha:rules/fail {"text":{"text":"陆逊的谦逊使其不能成为乐不思蜀的目标。","color":"red"}}
function sanguosha:ext/black_trick
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"text":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
