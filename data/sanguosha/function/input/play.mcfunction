# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:input/read_card with storage sanguosha:input dropped
# 原中文：["这张牌不在你的手牌中；已同步当前手牌。"]
execute unless score #owned sgs_ctx matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.input.play.text_001","fallback":"这张牌不在你的手牌中；已同步当前手牌。","color":"red"}}
function sanguosha:input/use_owned
