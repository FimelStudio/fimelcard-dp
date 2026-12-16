function catan:direct/buildings
# 原中文：["购买发展卡〔Q〕"]
function catan:direct/control {slot:3,action:23,label:{"translate":"fimel_card.game.21.catan.direct.controls.label_001","fallback":"购买发展卡〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:book"}
# 原中文：["银行／港口兑换〔Q〕"]
function catan:direct/control {slot:4,action:210,label:{"translate":"fimel_card.game.21.catan.direct.controls.label_002","fallback":"银行／港口兑换〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:gold_ingot"}
# 原中文：["玩家交易／查看报价〔Q〕"]
function catan:direct/control {slot:5,action:200,label:{"translate":"fimel_card.game.21.catan.direct.controls.label_003","fallback":"玩家交易／查看报价〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:emerald"}
# 原中文：["结束回合〔Q〕"]
function catan:direct/control {slot:6,action:29,label:{"translate":"fimel_card.game.21.catan.direct.controls.label_004","fallback":"结束回合〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:lime_dye"}
# 原中文：["投骰〔Q〕"]
function catan:direct/control {slot:7,action:10,label:{"translate":"fimel_card.game.21.catan.direct.controls.label_005","fallback":"投骰〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"card:aeroplane_chess/dice"}
# 原中文：["取消选择〔Q〕"]
function catan:direct/control {slot:8,action:999,label:{"translate":"fimel_card.game.21.catan.direct.controls.label_006","fallback":"取消选择〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:barrier"}
# 原中文：["放弃剩余免费道路〔Q两次〕"]
execute if entity @e[tag=ca.current,scores={ca_state=8},limit=1] run function catan:direct/control {slot:6,action:31,label:{"translate":"fimel_card.game.21.catan.direct.controls.label_007","fallback":"放弃剩余免费道路〔%1$s两次〕","with":[{"keybind":"key.drop"}]},model:"minecraft:barrier"}
execute if score @s ca_edit matches 1 run function catan:direct/resource_controls
execute if score @s ca_edit matches 3..5 run function catan:direct/resource_controls
execute if entity @e[tag=ca.current,scores={ca_state=7},limit=1] if score @s ca_side = @e[tag=ca.current,limit=1] ca_turn run function catan:direct/victims
