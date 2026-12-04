# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[问非所答] 正在收集大家的答案，请等待。"]
execute if entity @a[tag=wq.actor,scores={wq_guess=1}] run tellraw @a[tag=wq.actor] {"translate":"fimel_card.game.08.wenfei.ui.answer.text_001","fallback":"[问非所答] 正在收集大家的答案，请等待。",color:"yellow"}
execute if entity @a[tag=wq.actor,scores={wq_guess=1}] run return 0
data modify storage wenfei:ui secret set from entity @s data.wenfei.correct.text
# 原中文：["[仅你可见] 本轮秘密问题："]
# i18n:resolved
data modify storage cardtable:i18n value set value ""
data modify storage cardtable:i18n value set from storage wenfei:ui secret
function cardtable:i18n/coerce
data modify storage cardtable:i18n nbt.v0 set from storage cardtable:i18n component
tellraw @a[tag=wq.actor] [{"translate":"fimel_card.game.08.wenfei.ui.answer.text_002","fallback":"[仅你可见] 本轮秘密问题：",color:"gold"},{nbt:"nbt.v0",storage:"cardtable:i18n",interpret:true}]
# 原中文：["把答案写在书与笔第一页，点击完成后按Q提交，不要签名。只写答案，不抄问题；提交后不能修改。"]
execute unless score @s wq_input matches 1 run tellraw @a[tag=wq.actor] {"translate":"fimel_card.game.08.wenfei.ui.answer.text_003","fallback":"把答案写在书与笔第一页，点击完成后按%1$s提交，不要签名。只写答案，不抄问题；提交后不能修改。","with":[{"keybind":"key.drop"}],color:"yellow"}
# 原中文：["你的答案已提交，等待其他玩家。"]
execute if entity @a[tag=wq.actor,scores={wq_done=1}] run tellraw @a[tag=wq.actor] {"translate":"fimel_card.game.08.wenfei.ui.answer.text_004","fallback":"你的答案已提交，等待其他玩家。",color:"green"}
# 原中文：["按Q丢出紫色染料打开秘密回答对话框；最多64个字符，提交需要OP，关闭不保存草稿。"]
execute if score @s wq_input matches 1 if entity @a[tag=wq.actor,scores={wq_done=0}] run tellraw @a[tag=wq.actor] {"translate":"fimel_card.game.08.wenfei.ui.answer.text_005","fallback":"按%1$s丢出紫色染料打开秘密回答对话框；最多64个字符，提交需要OP，关闭不保存草稿。","with":[{"keybind":"key.drop"}],color:"yellow"}
execute if score @s wq_input matches 1 as @a[tag=wq.actor,scores={wq_done=0}] unless items entity @s hotbar.* minecraft:purple_dye[minecraft:custom_data~{wenfei:{tool:"answer_dialog"}}] unless items entity @s inventory.* minecraft:purple_dye[minecraft:custom_data~{wenfei:{tool:"answer_dialog"}}] unless items entity @s weapon.offhand minecraft:purple_dye[minecraft:custom_data~{wenfei:{tool:"answer_dialog"}}] run function wenfei:form/give_tool
