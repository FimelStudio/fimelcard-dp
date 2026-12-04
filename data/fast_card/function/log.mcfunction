# 调用示例：function fast_card:log {text:"测试消息"}
# Fast Card日志由自行添加ct.debug标签的玩家全局开启
# 原中文：["[Fast Card Debug] $(text)"]
$execute if entity @a[tag=ct.debug] as @a[tag=ct.debug] run tellraw @s [{"translate":"fimel_card.game.01.fast_card.log.text_001","fallback":"[Fast Card Debug] %1$s","with":[{"translate":"$(text)","fallback":"$(text)"}]}]
