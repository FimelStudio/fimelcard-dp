execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{tianyi:-1b} run return run function sanguosha:rules/fail {"text":{"text":"天义拼点未赢，本回合不能使用杀。","color":"red"}}
scoreboard players set #slash_limit sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run scoreboard players add #slash_limit sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{tianyi:1b} run scoreboard players add #slash_limit sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slash >= #slash_limit sgs_ctx unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 10 unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"crossbow"} run return run function sanguosha:rules/fail {"text":{"text":"本出牌阶段使用杀的次数已达上限。","color":"red"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slash >= #slash_limit sgs_ctx unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 10 if data storage sanguosha:runtime frame{zone:"weapon"} run return run function sanguosha:rules/fail {"text":{"text":"将诸葛连弩转化为杀后，该武器不再提供额外出杀次数。","color":"red"}}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{tianyi:-1b} run return run function sanguosha:rules/fail {"text":{"text":"天义拼点未赢，本回合不能使用杀。","color":"red"}}
function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run return run function sanguosha:rules/fail {"text":{"text":"诸葛亮没有手牌，空城使其不能成为杀的目标。","color":"red"}}
function sanguosha:rules/distance
function sanguosha:rules/range
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{tianyi:1b} if score #distance sgs_ctx > #range sgs_ctx run return run function sanguosha:rules/fail {"text":{"text":"目标不在你的攻击范围内，请考虑武器、两匹马和马术的距离修正。","color":"red"}}
