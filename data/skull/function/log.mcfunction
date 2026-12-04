# 原中文：["[骷髅牌 Debug] $(text)"]
$execute as @a[tag=ct.debug] run tellraw @s {"translate":"fimel_card.game.09.skull.log.text_001","fallback":"[骷髅牌 Debug] %1$s","with":[{"translate":"$(text)","fallback":"$(text)"}],color:"gray"}
