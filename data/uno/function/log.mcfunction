# 自行添加 ct.debug 后查看关键状态，默认不启用。
# 原中文：["[UNO Debug] $(text)"]
$tellraw @a[tag=ct.debug] [{"translate":"fimel_card.game.11.uno.log.text_001","fallback":"[UNO Debug] %1$s","with":[{"translate":"$(text)","fallback":"$(text)"}],color:"gray"}]
