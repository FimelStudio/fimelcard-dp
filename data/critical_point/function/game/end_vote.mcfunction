scoreboard players operation #ctx cp_ctx = @s cp_id
function critical_point:player/mark_audience
# 原中文：["[临界点] ","结束游戏投票已通过。"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.game.end_vote.text_002","fallback":"[临界点] ",color:'red'},{"translate":"fimel_card.game.07.critical_point.game.end_vote.text_001","fallback":"结束游戏投票已通过。",color:'yellow'}]
tag @a[tag=cp.audience] remove cp.audience
function critical_point:game/abort
