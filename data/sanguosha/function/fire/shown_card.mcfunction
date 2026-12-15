function sanguosha:feedback/chat_card with storage sanguosha:runtime response
# 原中文：["[三国杀] 火攻展示："]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.fire.shown_card.text_001","fallback":"[三国杀] 火攻展示：",color:"gold"},{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}]
data modify storage sanguosha:runtime shown set from storage sanguosha:runtime response
function sanguosha:prompt/close
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt
data modify storage sanguosha:runtime frame.suit set from storage sanguosha:runtime shown.suit
function sanguosha:fire/ask_cost with storage sanguosha:runtime frame
