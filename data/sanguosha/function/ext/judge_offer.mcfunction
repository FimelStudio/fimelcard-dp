execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"guicai"}] if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0] run return run function sanguosha:ext/guicai_prompt
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"guidao"}] run function sanguosha:ext/guidao_prompt
