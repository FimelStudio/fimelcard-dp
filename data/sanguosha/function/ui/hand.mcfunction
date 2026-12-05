# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui cards set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{skill:"yiji",prompt_kind:"skill_select"} run data modify storage sanguosha:ui cards set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.yiji
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run function sanguosha:ui/response_hand
function sanguosha:ui/card_grid
