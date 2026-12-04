function skull:player/audience
# 原中文：["[骷髅牌] 结束投票通过，返回大厅。"]
tellraw @a[tag=sk.audience] {"translate":"fimel_card.game.09.skull.game.end_vote.text_001","fallback":"[骷髅牌] 结束投票通过，返回大厅。",color:"yellow"}
function skull:game/abort
