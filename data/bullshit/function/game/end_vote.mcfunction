function bullshit:player/mark_audience
# 原中文：["[瞎掰王] ","结束投票已通过。"]
tellraw @a[tag=bw.audience] [{"translate":"fimel_card.game.05.bullshit.game.end_vote.text_002","fallback":"[瞎掰王] ",color:'yellow'},{"translate":"fimel_card.game.05.bullshit.game.end_vote.text_001","fallback":"结束投票已通过。",color:'yellow'}]
tag @a[tag=bw.audience] remove bw.audience
function bullshit:game/abort
