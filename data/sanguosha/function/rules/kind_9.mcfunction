function sanguosha:rules/zone
execute if score #legal sgs_ctx matches 0 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 21 run return run function sanguosha:rules/fail {"text":{"text":"陆逊的谦逊使其不能成为顺手牵羊的目标。","color":"red"}}
function sanguosha:rules/distance
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 14 if score #distance sgs_ctx matches 2.. run return run function sanguosha:rules/fail {"text":{"text":"顺手牵羊只能对距离1以内的角色使用。","color":"red"}}
function sanguosha:ext/black_trick
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"text":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
