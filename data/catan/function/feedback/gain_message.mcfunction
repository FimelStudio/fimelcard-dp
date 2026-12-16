# 原中文：["[卡坦岛] 收获 $(amount) 张$(label)，已放入物品栏。"]
$tellraw @a[tag=ca.audience,scores={ca_side=$(owner)}] {"translate":"fimel_card.game.21.catan.feedback.gain_message.text_001","fallback":"[卡坦岛] 收获 %1$s 张%2$s，已放入物品栏。","with":[{"translate":"$(amount)","fallback":"$(amount)"},$(label)],color:"green"}
