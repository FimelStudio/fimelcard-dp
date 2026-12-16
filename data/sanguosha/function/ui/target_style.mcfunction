# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui $(path).color set from storage sanguosha:ui target_line.color
$data modify storage sanguosha:ui $(path).click_event set from storage sanguosha:ui target_line.click_event
$execute if data storage sanguosha:ui $(path).extra[0] run function sanguosha:ui/target_style_children {path:"$(path).extra",index:0}
