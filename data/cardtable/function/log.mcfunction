# 调用示例：function cardtable:log {text:"测试消息"}
# 只要有玩家自行添加ct.debug标签，就向聊天和服务端控制台输出
# 原中文：["[牌桌 Debug] $(text)"]
$execute if entity @a[tag=ct.debug] as @a[tag=ct.debug] run tellraw @s [{"translate":"fimel_card.common.cardtable.log.text_001","fallback":"[牌桌 Debug] %1$s","with":[{"translate":"$(text)","fallback":"$(text)"}]}]
