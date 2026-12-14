# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #option sgs_ctx 0
data remove storage sanguosha:ui zone_name
data modify storage sanguosha:ui zone_cards set value []
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse.id run function sanguosha:ui/zone_equipment {zone:"offhorse"}
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run function sanguosha:ui/zone_equipment {zone:"defhorse"}
# 原中文：["装备区"]
function sanguosha:ui/zone_row {name:{"translate":"fimel_card.game.24.sanguosha.ui.prompt_horse.name_001","fallback":"装备区"}}
# 原中文：["已无可选牌 · 继续"]
execute if score #option sgs_ctx matches 0 run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_horse.text_001","fallback":"已无可选牌 · 继续","color":"gray"},"code":13}
