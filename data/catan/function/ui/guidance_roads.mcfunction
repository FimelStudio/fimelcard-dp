# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["还可免费修 $(guide_free) 路：第1格 Q 瞄准边；无处可建时在菜单放弃。"]
$data modify storage catan:ui guidance set value {"translate":"fimel_card.game.21.catan.ui.guidance_roads.text_001","fallback":"还可免费修 %1$s 路：第1格 %2$s 瞄准边；无处可建时在菜单放弃。","with":[{"translate":"$(guide_free)","fallback":"$(guide_free)"},{"keybind":"key.drop"}],color:"aqua"}
# 原中文：["免费修路余 $(guide_free) 次 · 第1格 Q 选边"]
$data modify storage catan:ui hud_guidance set value {"translate":"fimel_card.game.21.catan.ui.guidance_roads.text_002","fallback":"免费修路余 %1$s 次 · 第1格 %2$s 选边","with":[{"translate":"$(guide_free)","fallback":"$(guide_free)"},{"keybind":"key.drop"}],color:"aqua"}
