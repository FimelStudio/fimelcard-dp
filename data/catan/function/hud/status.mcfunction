# 原中文：["等待其他玩家行动"]
data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_001","fallback":"等待其他玩家行动","color":"yellow","bold":false}
# 原中文：["初始村庄：手持村庄瞄准交点，右键或Q两次确认"]
execute if entity @e[tag=ca.current,scores={ca_state=1},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_002","fallback":"初始村庄：手持村庄瞄准交点，%1$s或%2$s两次确认","with":[{"keybind":"key.use"},{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["初始道路：手持道路瞄准相邻边，右键或Q两次确认"]
execute if entity @e[tag=ca.current,scores={ca_state=2},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_003","fallback":"初始道路：手持道路瞄准相邻边，%1$s或%2$s两次确认","with":[{"keybind":"key.use"},{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["投骰前：骰子按Q，或使用旧发展卡"]
execute if entity @e[tag=ca.current,scores={ca_state=3},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_004","fallback":"投骰前：骰子按%1$s，或使用旧发展卡","with":[{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["行动：建造／交易；第4格Q一次购牌，第7格Q一次结束"]
execute if entity @e[tag=ca.current,scores={ca_state=4},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_005","fallback":"行动：建造／交易；第4格%1$s一次购牌，第7格%1$s一次结束","with":[{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["弃牌：资源按Q加入，撤销物品按Q退回，选满自动提交"]
execute if entity @e[tag=ca.current,scores={ca_state=5},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_006","fallback":"弃牌：资源按%1$s加入，撤销物品按%1$s退回，选满自动提交","with":[{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["强盗：瞄准新地块，右键或Q两次确认"]
execute if entity @e[tag=ca.current,scores={ca_state=6},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_007","fallback":"强盗：瞄准新地块，%1$s或%2$s两次确认","with":[{"keybind":"key.use"},{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["偷取：选择相邻对手"]
execute if entity @e[tag=ca.current,scores={ca_state=7},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_008","fallback":"偷取：选择相邻对手","color":"yellow","bold":false}
# 原中文：["免费修路：选择道路位置，或按Q放弃"]
execute if entity @e[tag=ca.current,scores={ca_state=8},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_009","fallback":"免费修路：选择道路位置，或按%1$s放弃","with":[{"keybind":"key.drop"}],"color":"yellow","bold":false}
# 原中文：["本局已结束"]
execute if entity @e[tag=ca.current,scores={ca_state=11},limit=1] run data modify storage fimel_title:io text set value {"translate":"fimel_card.game.21.catan.hud.status.text_010","fallback":"本局已结束","color":"yellow","bold":false}
function catan:hud/status_turn with entity @e[tag=ca.current,limit=1] data.catan
function catan:feedback/status
function catan:hud/selection_status
function catan:hud/center
