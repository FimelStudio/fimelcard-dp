function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges[{as_key:"supply_shortage"}] run return run function sanguosha:rules/fail {"text":{"text":"目标的判定区已经有同名延时锦囊。","color":"red"}}
function sanguosha:rules/distance
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 14 unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"duanliang"}] if score #distance sgs_ctx matches 2.. run return run function sanguosha:rules/fail {"text":{"text":"兵粮寸断只能对距离1以内的角色使用。","color":"red"}}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"duanliang"}] if score #distance sgs_ctx matches 3.. run return run function sanguosha:rules/fail {"text":{"text":"断粮只能对距离2以内的角色使用。","color":"red"}}
function sanguosha:ext/black_trick
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"text":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
