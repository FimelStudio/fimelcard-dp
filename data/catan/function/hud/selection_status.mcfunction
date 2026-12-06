# 原中文：["银行兑换：资源按Q选择支付，再选换取种类；确认兑换按Q一次"]
execute if score @s ca_edit matches 3 if score @s ca_step matches 0 run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @s ca_edit matches 3 if score @s ca_step matches 0 run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.21.catan.hud.selection_status.text_001","fallback":"银行兑换：资源按%1$s选择支付，再选换取种类；确认兑换按%1$s一次","with":[{"keybind":"key.drop"}]}
# 原中文：["已选支付资源：对要换取的资源按Q，然后确认兑换按Q一次"]
execute if score @s ca_edit matches 3 if score @s ca_step matches 1 run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @s ca_edit matches 3 if score @s ca_step matches 1 run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.21.catan.hud.selection_status.text_002","fallback":"已选支付资源：对要换取的资源按%1$s，然后确认兑换按%1$s一次","with":[{"keybind":"key.drop"}]}
# 原中文：["垄断：资源按Q选择种类，确认垄断按Q一次"]
execute if score @s ca_edit matches 4 run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @s ca_edit matches 4 run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.21.catan.hud.selection_status.text_003","fallback":"垄断：资源按%1$s选择种类，确认垄断按%1$s一次","with":[{"keybind":"key.drop"}]}
# 原中文：["丰收：资源按Q选择两张，确认丰收按Q一次"]
execute if score @s ca_edit matches 5 run function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text"}
execute if score @s ca_edit matches 5 run data modify storage fimel_title:io text merge value {"translate":"fimel_card.game.21.catan.hud.selection_status.text_004","fallback":"丰收：资源按%1$s选择两张，确认丰收按%1$s一次","with":[{"keybind":"key.drop"}]}
