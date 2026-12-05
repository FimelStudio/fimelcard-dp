# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui fragment set value {"text":"","font":"card:sanguosha/dialog","color":"white","shadow_color":0,"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"text":"公开区域的牌","color":"yellow"}}}
$data modify storage sanguosha:ui fragment.text set from storage sanguosha:catalog public_glyphs.c$(id)[$(slice)]
$data modify storage sanguosha:ui fragment.hover_event.value set from storage sanguosha:catalog messages.cards.c$(id).hover_event.value
execute if data storage sanguosha:ui back_cell.as_kind run function sanguosha:ui/public_judge_hover with storage sanguosha:ui back_cell
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
