# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["中国象棋 · 对局面板","$(phase)"]
$dialog show @s {"type":"minecraft:notice","title":{"translate":"fimel_card.game.13.xiangqi.ui.notice_show.text_001","fallback":"中国象棋 · 对局面板","color":"gold"},"body":[{"type":"minecraft:plain_message","width":460,"contents":{"translate":"$(phase)","fallback":"$(phase)","color":"yellow"}}],"pause":false}
