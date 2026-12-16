# 原中文：["[问非所答 Debug] $(text)"]
$execute as @a[tag=ct.debug] run tellraw @s {"translate":"fimel_card.game.08.wenfei.log.text_001","fallback":"[问非所答 Debug] %1$s","with":[{"translate":"$(text)","fallback":"$(text)"}],color:"gray"}
