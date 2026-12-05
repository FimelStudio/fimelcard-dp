# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/button {"label":{"text":"弃置选中的牌","color":"yellow"},"code":11}
function sanguosha:ui/text {"text":{"text":"弃牌阶段：手持牌按Q依次弃置，或在这里点选牌后弃置；弃到上限后自动继续。","color":"yellow"}}
