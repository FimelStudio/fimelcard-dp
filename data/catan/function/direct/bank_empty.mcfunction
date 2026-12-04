scoreboard players set @s ca_step 1
# 原中文：["银行的$(get_name)已用完，请改选其他资源。"]
$function catan:hud/notice {text:{"translate":"fimel_card.game.21.catan.direct.bank_empty.text_001","fallback":"银行的%1$s已用完，请改选其他资源。","with":[{"translate":"$(get_name)","fallback":"$(get_name)"}],color:"red"}}
