function hanabi:log {text:"结束游戏投票通过"}
scoreboard players operation #ctx_id hb_ctx = @s hb_id
# 原中文：["[花火] ","结束游戏投票已通过。"]
execute as @a[tag=hb.player] if score @s hb_id = #ctx_id hb_ctx run tellraw @s [{"translate":"fimel_card.game.03.hanabi.game.end_vote.text_001","fallback":"[花火] ",color:'light_purple'},{"translate":"fimel_card.game.03.hanabi.game.end_vote.text_002","fallback":"结束游戏投票已通过。",color:'yellow'}]
function hanabi:game/cleanup
