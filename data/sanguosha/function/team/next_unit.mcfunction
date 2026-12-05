scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_acted 1
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining[0] run return run function sanguosha:team/continue_unit
function sanguosha:team/change_team
