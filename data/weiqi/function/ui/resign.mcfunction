# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless entity @e[tag=go.current,scores={go_state=1..2},limit=1] run return 0
function weiqi:ui/begin
# 原中文：["确认认输？"]
data modify storage weiqi:ui phase set value "fimel_card.game.20.weiqi.ui.resign.value_001"
# 原中文：["确认认输"]
function weiqi:ui/button {code:31,label:{"translate":"fimel_card.game.20.weiqi.ui.resign.label_001","fallback":"确认认输"},color:"red"}
function cardtable:i18n/call {"fn":"weiqi:ui/show","source":"storage","target":"weiqi:ui","path":"","prefix":"","label":0,"line_count":0,"count_text":0,"name":0,"estimate_note":1}
tag @a[tag=go.actor] remove go.actor
