# 调用示例：function abraca:log {text:"测试消息"}
# 只有自行添加 ct.debug 标签的玩家会收到出包魔法师调试日志。
# 原中文：["[出包魔法师 Debug] $(text)"]
$execute if entity @a[tag=ct.debug] as @a[tag=ct.debug] run tellraw @s [{"translate":"fimel_card.game.04.abraca.log.text_001","fallback":"[出包魔法师 Debug] %1$s","with":[{"translate":"$(text)","fallback":"$(text)"}],color:"dark_gray"}]
