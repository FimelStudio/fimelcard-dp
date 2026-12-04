function skull:player/audience
# 原中文：["[骷髅牌] 有玩家离线或离开，本局结束。"]
tellraw @a[tag=sk.audience] {"translate":"fimel_card.game.09.skull.game.player_left.text_001","fallback":"[骷髅牌] 有玩家离线或离开，本局结束。",color:"yellow"}
function skull:log {text:"在线玩家不完整，中止本桌"}
function skull:game/abort
