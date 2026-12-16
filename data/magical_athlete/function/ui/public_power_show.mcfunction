# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["当前继承 · $(name)：$(ability)\n\n"]
$data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.public_power_show.text_001","fallback":"当前继承 · %1$s：%2$s\n\n","with":[{"translate":"$(name)","fallback":"$(name)"},{"translate":"$(ability)","fallback":"$(ability)"}],color:"yellow"}
