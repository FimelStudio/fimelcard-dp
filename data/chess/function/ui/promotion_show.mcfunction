# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["国际象棋 · 兵的升变","请选择升变棋子。","稍后选择"]
$dialog show @s {"type":"minecraft:multi_action","title":{"translate":"fimel_card.game.12.chess.ui.promotion_show.text_001","fallback":"国际象棋 · 兵的升变","color":"gold"},"body":[{"type":"minecraft:plain_message","width":460,"contents":{"translate":"fimel_card.game.12.chess.ui.promotion_show.text_002","fallback":"请选择升变棋子。","color":"white"}}],"columns":2,"actions":$(buttons),"exit_action":{"label":{"translate":"fimel_card.game.12.chess.ui.promotion_show.text_003","fallback":"稍后选择"}},"pause":false}
