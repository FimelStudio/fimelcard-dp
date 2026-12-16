function wenfei:player/mark_audience
# 原中文：["[问非所答] 有玩家离线或离开，本局结束。"]
tellraw @a[tag=wq.audience] {"translate":"fimel_card.game.08.wenfei.game.player_left.text_001","fallback":"[问非所答] 有玩家离线或离开，本局结束。",color:"yellow"}
function wenfei:log {text:"有人离线，清理本桌"}
function wenfei:game/abort
