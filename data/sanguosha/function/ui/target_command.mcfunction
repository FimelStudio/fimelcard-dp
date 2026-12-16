# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui target_line.click_event set value {action:"run_command",command:"trigger sgs_ui set $(command)"}
function sanguosha:ui/target_style {path:"target_line"}
