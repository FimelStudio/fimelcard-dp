$data modify storage sanguosha:runtime frame.target set value $(source)
$data modify storage sanguosha:runtime frame.source set value $(actor)
data modify storage sanguosha:runtime frame.kind set value 9
data modify storage sanguosha:runtime frame.flags set value 1
function sanguosha:queue/context with storage sanguosha:runtime frame
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run return 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["反馈：获得伤害来源的一张手牌或装备，不能取判定区。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zone","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.fankui.text_001","fallback":"反馈：获得伤害来源的一张手牌或装备，不能取判定区。","color":"yellow"},"accept":"sanguosha:response/zone","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
function sanguosha:feedback/skill {key:"fankui"}
