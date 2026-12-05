# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:feedback/notice {"text":{"text":"这个窗口已经失效，请重新打开；没有扣除任何牌。","color":"red"}}
function sanguosha:ui/open
