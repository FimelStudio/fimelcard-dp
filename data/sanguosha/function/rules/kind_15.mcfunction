function sanguosha:rules/other
execute if score #legal sgs_ctx matches 0 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id run return run function sanguosha:rules/fail {"text":{"text":"借刀杀人的第一目标必须装备武器。","color":"red"}}
