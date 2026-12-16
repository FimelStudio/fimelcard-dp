function hanabi:log {text:"有参赛玩家离线，合作牌局立即结束"}
scoreboard players operation #ctx_id hb_ctx = @s hb_id
# 原中文：["[花火] ","有玩家离线，本场游戏已经结束。"]
execute as @a[tag=hb.player] if score @s hb_id = #ctx_id hb_ctx run tellraw @s [{"translate":"fimel_card.game.03.hanabi.game.player_left.text_001","fallback":"[花火] ",color:'light_purple'},{"translate":"fimel_card.game.03.hanabi.game.player_left.text_002","fallback":"有玩家离线，本场游戏已经结束。",color:'yellow'}]
function hanabi:game/cleanup
