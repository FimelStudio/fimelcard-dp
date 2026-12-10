function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id run return run function sanguosha:rules/fail {"text":{"text":"借刀杀人的第一目标必须装备武器。","color":"red"}}
function sanguosha:ext/black_trick
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"text":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
