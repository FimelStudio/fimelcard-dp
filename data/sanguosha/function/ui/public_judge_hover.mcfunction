# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute store result score #public_base_kind sgs_ctx run data get storage sanguosha:catalog cards[{id:$(id)}].kind
$execute if score #public_base_kind sgs_ctx matches $(as_kind) run return 0
$data modify storage sanguosha:ui judge_type set from storage sanguosha:catalog messages.types.t$(as_kind)
data modify storage sanguosha:ui original_hover set from storage sanguosha:ui fragment.hover_event.value
# 原中文：["判定区："]
data modify storage sanguosha:ui fragment.hover_event.value set value {"translate":"fimel_card.game.24.sanguosha.ui.public_judge_hover.text_001","fallback":"判定区：",color:"yellow",extra:[]}
data modify storage sanguosha:ui fragment.hover_event.value.extra append from storage sanguosha:ui judge_type
data modify storage sanguosha:ui fragment.hover_event.value.extra append value {"text":"\n","color":"white"}
data modify storage sanguosha:ui fragment.hover_event.value.extra append from storage sanguosha:ui judge_type.hover_event.value
# 原中文：["\n原牌："]
data modify storage sanguosha:ui fragment.hover_event.value.extra append value {"translate":"fimel_card.game.24.sanguosha.ui.public_judge_hover.text_002","fallback":"\n原牌：","color":"gray"}
data modify storage sanguosha:ui fragment.hover_event.value.extra append from storage sanguosha:ui original_hover
