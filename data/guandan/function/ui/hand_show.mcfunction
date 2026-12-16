# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["掼蛋 · 手牌","上一手：","从大到小排列，同点数上下堆叠；点击露出的牌面选中／取消，金边表示选中，★表示级牌（红桃级牌为逢人配）。","返回游戏（保留选择）"]
$dialog show @s {"type":"minecraft:multi_action","title":{"translate":"fimel_card.game.18.guandan.ui.hand_show.text_004","fallback":"掼蛋 · 手牌","color":"gold"},"body":[{"type":"minecraft:plain_message","width":440,"contents":$(phase)},{"type":"minecraft:plain_message","width":440,"contents":[{"translate":"fimel_card.game.18.guandan.ui.hand_show.text_001","fallback":"上一手：","color":"gray"},$(last_play)]},{"type":"minecraft:plain_message","width":440,"contents":$(info)},{"type":"minecraft:plain_message","width":440,"contents":{"translate":"fimel_card.game.18.guandan.ui.hand_show.text_002","fallback":"从大到小排列，同点数上下堆叠；点击露出的牌面选中／取消，金边表示选中，★表示级牌（红桃级牌为逢人配）。","color":"gray"}},{"type":"minecraft:plain_message","width":690,"contents":$(grid)}],"columns":4,"actions":$(buttons),"exit_action":{"label":{"translate":"fimel_card.game.18.guandan.ui.hand_show.text_003","fallback":"返回游戏（保留选择）"},"action":{"type":"minecraft:run_command","command":"trigger gd_action set $(close)"}},"pause":false,"can_close_with_escape":true,"after_action":"none"}
