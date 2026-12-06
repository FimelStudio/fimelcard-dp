# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage guandan:ui fragment set value {text:"",font:"card:guandan/stack",color:"white",shadow_color:0,click_event:{action:"run_command",command:""},hover_event:{action:"show_text",value:{text:""}}}
$data modify storage guandan:ui fragment.text set from storage guandan:ui stack_columns[$(column)].cards[$(index)].slices[$(slice)]
$data modify storage guandan:ui fragment.click_event.command set from storage guandan:ui stack_columns[$(column)].cards[$(index)].command
$data modify storage cardtable:i18n value set from storage guandan:ui stack_columns[$(column)].cards[$(index)].name
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"guandan:ui","path":"fragment.hover_event.value"}
data modify storage guandan:ui fragment.hover_event.value merge from storage cardtable:i18n component
execute if score #ui_stack_index gd_ctx matches 1.. run data modify storage guandan:ui fragment.font set value "card:guandan/stack_joined"
data modify storage guandan:ui grid.extra append from storage guandan:ui fragment
data modify storage guandan:ui grid.extra append value {text:"",font:"card:guandan/stack_spacing"}
