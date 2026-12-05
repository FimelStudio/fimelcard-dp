function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run return run function sanguosha:rules/fail {"text":{"text":"诸葛亮没有手牌，空城使其不能成为杀的目标。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slash matches 1.. unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 10 unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"crossbow"} run return run function sanguosha:rules/fail {"text":{"text":"本出牌阶段已经使用过杀；需要咆哮或诸葛连弩才能继续使用。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slash matches 1.. unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 10 if data storage sanguosha:runtime frame{zone:"weapon"} run return run function sanguosha:rules/fail {"text":{"text":"将武器转化为杀时，该武器不再提供额外出杀次数。","color":"red"}}
function sanguosha:rules/distance
function sanguosha:rules/range
execute if score #distance sgs_ctx > #range sgs_ctx run return run function sanguosha:rules/fail {"text":{"text":"目标不在你的攻击范围内，请考虑武器、两匹马和马术的距离修正。","color":"red"}}
