function sanguosha:skill/give_selected
data modify storage sanguosha:runtime yiji_costs set from storage sanguosha:runtime frame.selected
function sanguosha:skill/yiji_trim
function sanguosha:system/bump
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.yiji[0] run function sanguosha:skill/select with storage sanguosha:runtime frame
