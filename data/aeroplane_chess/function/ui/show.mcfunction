# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["飞行棋 · 对局","$(status)\n你：$(own)方 · 当前：$(color)方 · 骰子：$(dice)","返回游戏"]
$dialog show @s {"type":"minecraft:multi_action","title":{"translate":"fimel_card.game.15.aeroplane_chess.ui.show.text_001","fallback":"飞行棋 · 对局","color":"gold"},"body":[{"type":"minecraft:plain_message","width":380,"contents":{"translate":"fimel_card.game.15.aeroplane_chess.ui.show.text_002","fallback":"%1$s\n你：%2$s方 · 当前：%3$s方 · 骰子：%4$s","with":[{"translate":"$(status)","fallback":"$(status)"},{"translate":"$(own)","fallback":"$(own)"},{"translate":"$(color)","fallback":"$(color)"},{"translate":"$(dice)","fallback":"$(dice)"}]}}],"pause":false,"can_close_with_escape":true,"after_action":"close","actions":$(buttons),"columns":2,"exit_action":{"label":{"translate":"fimel_card.game.15.aeroplane_chess.ui.show.text_003","fallback":"返回游戏"},"width":140}}
