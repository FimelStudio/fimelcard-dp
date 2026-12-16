# 原中文：["收到交易报价：手持玩家交易物品按Q查看／答复"]
$execute if score @s ca_side matches $(to) run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
$execute if score @s ca_side matches $(to) run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.21.catan.feedback.trade_status.text_001","fallback":"收到交易报价：手持玩家交易物品按%1$s查看／答复","with":[{"keybind":"key.drop"}]}
