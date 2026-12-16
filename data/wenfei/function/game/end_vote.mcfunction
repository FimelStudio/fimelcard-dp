function wenfei:player/mark_audience
# 原中文：["[问非所答] 结束投票通过，本局提前结束。"]
tellraw @a[tag=wq.audience] {"translate":"fimel_card.game.08.wenfei.game.end_vote.text_001","fallback":"[问非所答] 结束投票通过，本局提前结束。",color:"yellow"}
function wenfei:log {text:"结束投票通过"}
function wenfei:game/abort
