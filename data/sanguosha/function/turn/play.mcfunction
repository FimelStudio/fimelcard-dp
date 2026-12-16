execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipplay matches 1 run return run function sanguosha:turn/discard with storage sanguosha:runtime frame
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"shensu"}] run return run function sanguosha:ext/offer_play_shensu
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 4
function sanguosha:system/bump
