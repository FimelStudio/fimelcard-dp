# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(color)方"," · $(phase) · 骰子 $(dice)"]
$title @a[tag=ac.audience] actionbar [{"translate":"fimel_card.game.15.aeroplane_chess.ui.board_status_show.text_001","fallback":"%1$s方","with":[{"translate":"$(color)","fallback":"$(color)"}],color:"gold"},{"translate":"fimel_card.game.15.aeroplane_chess.ui.board_status_show.text_002","fallback":" · %1$s · 骰子 %2$s","with":[{"translate":"$(phase)","fallback":"$(phase)"},{"translate":"$(dice)","fallback":"$(dice)"}],color:"white"}]
