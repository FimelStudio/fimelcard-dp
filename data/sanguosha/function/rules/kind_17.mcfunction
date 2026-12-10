execute unless entity @e[type=minecraft:marker,tag=sgs.target,limit=1] run return run function sanguosha:rules/fail {"text":{"text":"请指定一名有手牌的角色。","color":"red"}}
execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return run function sanguosha:rules/fail {"text":{"text":"目标已经阵亡。","color":"red"}}
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run return run function sanguosha:rules/fail {"text":{"text":"目标没有手牌，不能使用火攻。","color":"red"}}
function sanguosha:ext/black_trick
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return run function sanguosha:rules/fail {"text":{"text":"帷幕：贾诩不能成为黑色锦囊的目标。","color":"red"}}
