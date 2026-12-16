$execute if predicate {condition:"minecraft:value_check",value:$(amount),range:{max:0}} run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.source
# 原中文：["寒冰剑：依次弃置目标的两张手牌或装备；替代本次伤害。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zone","prompt_text":{"translate":"fimel_card.game.24.sanguosha.combat.ice_pick.text_001","fallback":"寒冰剑：依次弃置目标的两张手牌或装备；替代本次伤害。","color":"yellow"},"accept":"sanguosha:combat/ice_discard","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
