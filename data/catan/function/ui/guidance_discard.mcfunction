# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["你须弃 $(guide_due) 张：第9格 Q → 选择弃牌，用 ＋／− 选满后确认。"]
$data modify storage catan:ui guidance set value {"translate":"fimel_card.game.21.catan.ui.guidance_discard.text_001","fallback":"你须弃 %1$s 张：第9格 %2$s → 选择弃牌，用 ＋／− 选满后确认。","with":[{"translate":"$(guide_due)","fallback":"$(guide_due)"},{"keybind":"key.drop"}],color:"red"}
# 原中文：["你须弃 $(guide_due) 张 · 第9格 Q 菜单"]
$data modify storage catan:ui hud_guidance set value {"translate":"fimel_card.game.21.catan.ui.guidance_discard.text_002","fallback":"你须弃 %1$s 张 · 第9格 %2$s 菜单","with":[{"translate":"$(guide_due)","fallback":"$(guide_due)"},{"keybind":"key.drop"}],color:"red"}
