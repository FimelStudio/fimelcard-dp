# 原中文：[""]
$data modify entity @s data.sgs.last_play set value {kind:$(kind),cards:[],public_label:{"text":""},key:"",description:{"text":""}}
$data modify storage sanguosha:runtime played_type set from storage sanguosha:catalog card_types[{kind:$(kind)}]
data modify entity @s data.sgs.last_play.public_label set from storage sanguosha:runtime played_type.name
data modify entity @s data.sgs.last_play.key set from storage sanguosha:runtime played_type.key
data modify entity @s data.sgs.last_play.description set from storage sanguosha:runtime played_type.description
$execute unless predicate {condition:"minecraft:value_check",value:$(card),range:0} run data modify entity @s data.sgs.last_play.cards append from storage sanguosha:catalog cards[{id:$(card)}]
$data modify storage sanguosha:runtime played_materials set value $(materials)
$data modify storage sanguosha:runtime played_skill set value {skill:"$(skill)"}
function sanguosha:history/materials
# 原中文：["武圣 → 杀"]
execute if data storage sanguosha:runtime played_skill{skill:"wusheng"} run data modify entity @s data.sgs.last_play.public_label set value {"translate":"fimel_card.game.24.sanguosha.history.set.value_001","fallback":"武圣 → 杀"}
# 原中文：["龙胆 → 杀"]
execute if data storage sanguosha:runtime played_skill{skill:"longdan"} run data modify entity @s data.sgs.last_play.public_label set value {"translate":"fimel_card.game.24.sanguosha.history.set.value_002","fallback":"龙胆 → 杀"}
# 原中文：["奇袭 → 过河拆桥"]
execute if data storage sanguosha:runtime played_skill{skill:"qixi"} run data modify entity @s data.sgs.last_play.public_label set value {"translate":"fimel_card.game.24.sanguosha.history.set.value_003","fallback":"奇袭 → 过河拆桥"}
# 原中文：["国色 → 乐不思蜀"]
execute if data storage sanguosha:runtime played_skill{skill:"guose"} run data modify entity @s data.sgs.last_play.public_label set value {"translate":"fimel_card.game.24.sanguosha.history.set.value_004","fallback":"国色 → 乐不思蜀"}
# 原中文：["激将 → 杀"]
execute if data storage sanguosha:runtime played_skill{skill:"jijiang"} run data modify entity @s data.sgs.last_play.public_label set value {"translate":"fimel_card.game.24.sanguosha.history.set.value_005","fallback":"激将 → 杀"}
function sanguosha:system/dirty
