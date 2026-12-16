data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.hand[]
data modify entity @s data.sgs.hand set value []
execute if data entity @s data.sgs.equipment.weapon.id run function sanguosha:equipment/remove {slot:"weapon",to:0}
execute if data entity @s data.sgs.equipment.armor.id run function sanguosha:equipment/remove {slot:"armor",to:0}
execute if data entity @s data.sgs.equipment.offhorse.id run function sanguosha:equipment/remove {slot:"offhorse",to:0}
execute if data entity @s data.sgs.equipment.defhorse.id run function sanguosha:equipment/remove {slot:"defhorse",to:0}
# 原中文：["[三国杀] 主公击杀忠臣，弃置其全部手牌和装备。"]
tellraw @a[tag=sgs.audience] {"translate":"fimel_card.game.24.sanguosha.death.lord_penalty.text_001","fallback":"[三国杀] 主公击杀忠臣，弃置其全部手牌和装备。","color":"red"}
