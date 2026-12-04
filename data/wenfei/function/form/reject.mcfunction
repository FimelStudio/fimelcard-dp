# 原中文：["[问非所答] 提交失败：窗口已过期，或答案不在1至64个字符范围内。请按Q重新打开填写。"]
tellraw @s {"translate":"fimel_card.game.08.wenfei.form.reject.text_001","fallback":"[问非所答] 提交失败：窗口已过期，或答案不在1至64个字符范围内。请按%1$s重新打开填写。","with":[{"keybind":"key.drop"}],color:"red"}
tag @e[tag=wq.form_controller] remove wq.form_controller
data remove storage wenfei:form incoming
