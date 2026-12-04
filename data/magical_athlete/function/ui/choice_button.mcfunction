# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function cardtable:i18n/call {"fn":"magical_athlete:direct/choice_item","source":"storage","target":"magical_athlete:ui","path":"option","prefix":"option.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
