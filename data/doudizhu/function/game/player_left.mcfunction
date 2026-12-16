function doudizhu:player/audience
# 原中文：["[斗地主] 玩家离开，本局结束。"]
tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.game.player_left.text_001","fallback":"[斗地主] 玩家离开，本局结束。",color:"yellow"}
function doudizhu:game/abort
tag @a[tag=dd.audience] remove dd.audience
tag @e[tag=dd.actors] remove dd.actors
