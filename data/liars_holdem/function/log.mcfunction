# 调用示例：function liars_holdem:log {text:"测试消息"}
# 只要有玩家自行添加ct.debug标签，就向聊天和服务端控制台输出
# 原中文：["[赌命德州扑克 Debug] $(text)"]
$execute if entity @a[tag=ct.debug] as @a[tag=ct.debug] run tellraw @s [{"translate":"fimel_card.game.02.liars_holdem.log.text_001","fallback":"[赌命德州扑克 Debug] %1$s","with":[{"translate":"$(text)","fallback":"$(text)"}]}]
