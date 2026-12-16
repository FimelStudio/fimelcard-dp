# 原中文：["支付$(give_name)$(ratio)张（持有$(have)）；再对要换取的资源按Q。"]
$function catan:hud/notice {text:{"translate":"fimel_card.game.21.catan.direct.pay_note.text_001","fallback":"支付%1$s%2$s张（持有%3$s）；再对要换取的资源按%4$s。","with":[{"translate":"$(give_name)","fallback":"$(give_name)"},{"translate":"$(ratio)","fallback":"$(ratio)"},{"translate":"$(have)","fallback":"$(have)"},{"keybind":"key.drop"}],color:"aqua"}}
