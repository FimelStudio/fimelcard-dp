# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #option sgs_ctx 0
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run function sanguosha:ui/hidden_hand
data remove storage sanguosha:ui zone_name
data modify storage sanguosha:ui zone_cards set value []
execute unless data storage sanguosha:runtime frame{flags:2} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id run function sanguosha:ui/zone_equipment {zone:"weapon"}
execute unless data storage sanguosha:runtime frame{flags:2} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor.id run function sanguosha:ui/zone_equipment {zone:"armor"}
execute unless data storage sanguosha:runtime frame{flags:2} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse.id run function sanguosha:ui/zone_equipment {zone:"offhorse"}
execute unless data storage sanguosha:runtime frame{flags:2} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run function sanguosha:ui/zone_equipment {zone:"defhorse"}
# 原中文：["装备区"]
function sanguosha:ui/zone_row {name:{"translate":"fimel_card.game.24.sanguosha.ui.prompt_zone.name_001","fallback":"装备区"}}
execute unless data storage sanguosha:runtime frame{flags:1} unless data storage sanguosha:runtime frame{flags:2} run function sanguosha:ui/zone_judges
# 原中文：["已无可选牌 · 继续"]
execute if score #option sgs_ctx matches 0 run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_zone.text_001","fallback":"已无可选牌 · 继续","color":"gray"},"code":13}
