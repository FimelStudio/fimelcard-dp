tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(cost_owner) run tag @s add sgs.actor
data modify storage sanguosha:runtime costs set from storage sanguosha:runtime spear_action.selected
function sanguosha:skill/discard_loop
data modify storage sanguosha:runtime history_action set from storage sanguosha:runtime spear_action
data modify storage sanguosha:runtime history_action.kind set value 1
data modify storage sanguosha:runtime history_action.card set value 0
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:history/set with storage sanguosha:runtime history_action
# 原中文：["[三国杀] ","将两张手牌当杀打出。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.combat.spear_discard.text_001","fallback":"[三国杀] ","color":"gold"},{"nbt":"data.sgs.name","entity":"@e[type=minecraft:marker,tag=sgs.actor,limit=1]","interpret":true},{"translate":"fimel_card.game.24.sanguosha.combat.spear_discard.text_002","fallback":"将两张手牌当杀打出。","color":"yellow"}]
function sanguosha:queue/context with storage sanguosha:runtime frame
