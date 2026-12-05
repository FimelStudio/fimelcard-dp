# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute unless data storage love_letter:ui card_cells[$(index)] run return 0
$data modify storage love_letter:ui render_cell set from storage love_letter:ui card_cells[$(index)]
$data modify storage love_letter:ui render_cell.component.extra[0].text set from storage love_letter:ui render_cell.glyphs[$(strip)]
data remove storage love_letter:ui render_cell.component.extra[0].translate
data remove storage love_letter:ui render_cell.component.extra[0].fallback
data modify storage love_letter:ui cards.extra append from storage love_letter:ui render_cell.component
