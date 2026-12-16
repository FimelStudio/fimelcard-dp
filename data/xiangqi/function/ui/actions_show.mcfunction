# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set @s ct_ui_close 0
scoreboard players enable @s ct_ui_close
# 原中文：["中国象棋 · 对局面板","$(phase)","返回棋盘"]
$dialog show @s {"type":"minecraft:multi_action","title":{"translate":"fimel_card.game.13.xiangqi.ui.actions_show.text_001","fallback":"中国象棋 · 对局面板","color":"gold"},"body":[{"type":"minecraft:plain_message","width":460,"contents":{"translate":"$(phase)","fallback":"$(phase)","color":"yellow"}}],"columns":2,"actions":$(buttons),"exit_action":{"label":{"translate":"fimel_card.game.13.xiangqi.ui.actions_show.text_002","fallback":"返回棋盘"},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}},"pause":false,after_action:"none"}
