# 原中文：["木材〔Q选择〕"]
function catan:direct/control {slot:0,action:900,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_001","fallback":"木材〔%1$s选择〕","with":[{"keybind":"key.drop"}]},model:"card:catan/resource/wood"}
# 原中文：["砖块〔Q选择〕"]
function catan:direct/control {slot:1,action:901,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_002","fallback":"砖块〔%1$s选择〕","with":[{"keybind":"key.drop"}]},model:"card:catan/resource/brick"}
# 原中文：["羊毛〔Q选择〕"]
function catan:direct/control {slot:2,action:902,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_003","fallback":"羊毛〔%1$s选择〕","with":[{"keybind":"key.drop"}]},model:"card:catan/resource/wool"}
# 原中文：["粮食〔Q选择〕"]
function catan:direct/control {slot:3,action:903,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_004","fallback":"粮食〔%1$s选择〕","with":[{"keybind":"key.drop"}]},model:"card:catan/resource/grain"}
# 原中文：["矿石〔Q选择〕"]
function catan:direct/control {slot:4,action:904,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_005","fallback":"矿石〔%1$s选择〕","with":[{"keybind":"key.drop"}]},model:"card:catan/resource/ore"}
# 原中文：["撤销一张待弃资源〔Q〕"]
execute if score @s ca_edit matches 1 run function catan:direct/control {slot:5,action:998,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_006","fallback":"撤销一张待弃资源〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:arrow"}
# 原中文：["确认兑换〔Q〕"]
execute if score @s ca_edit matches 3 run function catan:direct/control {slot:6,action:352,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_007","fallback":"确认兑换〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:lime_dye"}
# 原中文：["确认垄断〔Q〕"]
execute if score @s ca_edit matches 4 run function catan:direct/control {slot:6,action:353,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_008","fallback":"确认垄断〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:lime_dye"}
# 原中文：["确认丰收〔Q〕"]
execute if score @s ca_edit matches 5 run function catan:direct/control {slot:6,action:354,label:{"translate":"fimel_card.game.21.catan.direct.resource_controls.label_009","fallback":"确认丰收〔%1$s〕","with":[{"keybind":"key.drop"}]},model:"minecraft:lime_dye"}
