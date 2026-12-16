# 原中文：["$(give_name)不足：按当前港口比例需$(ratio)张换1张，你只有$(have)张。"]
$function catan:hud/notice {text:{"translate":"fimel_card.game.21.catan.direct.bank_short.text_001","fallback":"%1$s不足：按当前港口比例需%2$s张换1张，你只有%3$s张。","with":[{"translate":"$(give_name)","fallback":"$(give_name)"},{"translate":"$(ratio)","fallback":"$(ratio)"},{"translate":"$(have)","fallback":"$(have)"}],color:"red"}}
