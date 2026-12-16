# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["本轮密码：$(d1)－$(d2)－$(d3)    下方为己方1—4号词条："]
$data modify storage decrypto:form dialog.body[0].contents set value {"translate":"fimel_card.game.06.decrypto.prompt.labels.text_001","fallback":"本轮密码：%1$s－%2$s－%3$s    下方为己方1—4号词条：","with":[{"translate":"$(d1)","fallback":"$(d1)"},{"translate":"$(d2)","fallback":"$(d2)"},{"translate":"$(d3)","fallback":"$(d3)"}],color:"gold"}
# 原中文：["$(d1)："]
$data modify storage decrypto:form dialog.inputs[0].label set value {"translate":"fimel_card.game.06.decrypto.prompt.labels.text_002","fallback":"%1$s：","with":[{"translate":"$(d1)","fallback":"$(d1)"}],color:"gold"}
# 原中文：["$(d2)："]
$data modify storage decrypto:form dialog.inputs[1].label set value {"translate":"fimel_card.game.06.decrypto.prompt.labels.text_003","fallback":"%1$s：","with":[{"translate":"$(d2)","fallback":"$(d2)"}],color:"gold"}
# 原中文：["$(d3)："]
$data modify storage decrypto:form dialog.inputs[2].label set value {"translate":"fimel_card.game.06.decrypto.prompt.labels.text_004","fallback":"%1$s：","with":[{"translate":"$(d3)","fallback":"$(d3)"}],color:"gold"}
$data modify storage decrypto:form dialog.yes.action.template set value "function decrypto:prompt/submit {p:{a:'$(a)',b:'$(b)',c:'$(c)',t:$(table),n:$(token)}}"
